Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38784606A31F
	for <linux-mediatek@archiver.kernel.org>; Tue, 29 Dec 2026 23:15:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=sP9QsCpG;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DeNLR1RH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=VlYZQaQZHkcEHPzwokyrGOdCT9LCsssiLcwqJdaXySU=; b=sP9QsCpGaEguz15r1lkt89Vs7G
	uCXZFZjCzzOnf0Q+feeH4loBtnH2fGp9BU0KBbIJlhgyONHQ7E15pmfBz0+/kRROlv0LFpQfhpvyG
	rlZd/SHFPQoCUOj6VZSC3L0kv+IRB7m9VX7z1YI4dkJ/Y/qUE+M+s5JAD0AnR6qngK1A7Cl6lSEaa
	9NtxedX2K82pXPYpEFrn6RrcmD3x02LfJ+EsCDetaFuiruAhEQEIBkDcKJLtlxPuLY0VudP9r2t4j
	clRrcp9IVFyNBBnoPZLh8y9Y9NZa7wgGOtGpNOXLywf+q4+T+8rPWp0+WfWYfeWoNBQxYzCRMkPFA
	HQrxgdgA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xigPe-00000004kdi-3vxN;
	Tue, 29 Dec 2026 23:15:26 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xigPU-00000004kYu-476y;
	Tue, 29 Dec 2026 23:15:17 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 267D46022F;
	Tue, 29 Dec 2026 23:15:16 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798586115;
	b=X81QbOiWhb39TivG0IUq+LrQ8M1gBuAn6iPhzvNOk/bIgGHua7onJJKZJVOYK/PN41Qv
	 qkk3vXMlfQGfV5mj90R5J/uqKq3P7Ix+TdDAfu3Z9uMDrTbq03SxV8UC2W5vIcLqfQzyZ
	 q8BdL3Y9EkzkRrPPY6AZUW7GoP2ayvJVwFxFvu1kI5dg55CrqZXTfmlIMMK8w3ctzsddI
	 nFN/BTJfcSzavoGMT041C3/YNrZH7PZUaDCmkN1ism0t6w2H8BwBL0Jfazf13HeMQPiiP
	 vrKkt5VGu3A2lDRe7EBwyU4Fc7Oe0WOWdMl/RqBta2b2Q+2p0I/xCYTe+BLVrJG1D6Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798586115;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=VlYZQaQZHkcEHPzwokyrGOdCT9LCsssiLcwqJdaXySU=;
	b=H/JaoypKJ3bHc/LbO41DBm0c+7rWFhlcTEgykFTnCIiPMYidJYnsfV2REaAOGHlR4kyr
	 2sksMMilA5wPY6Hjnz64munOnzINH+WIq8vWi9HCIMVKgp2qkf1aTmvTWESVqGI1KByTg
	 SYNcRTW82Ow6PMgbmGvcEblEdgLuE2S5fNXtONuedsNx+2c5pjVngBrUsn1gFmGwkZt/o
	 JsPLItEHeToIU/MAVbIyuNiPvOdhtVGwWloHQDh4g+EFB+r7aEPEbAbK55+CROTfosKN2
	 X7sTdTiCxLXlViqf2qMrMdJoczxjWx1fxm0GIbvGzQJb60Ef6GbHv45JvJt6cUmIB6w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 7BCB71F000DD;
	Tue, 29 Dec 2026 23:15:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798586115;
	bh=VlYZQaQZHkcEHPzwokyrGOdCT9LCsssiLcwqJdaXySU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=DeNLR1RHtpblKekh8r7CT/xG2y2actAH90H0h4jJ4JgL6P4IfSAhorKNBRKWbHXT/
	 RNU7RiHMt+Pnz39VUrmk8s+UBrjBPPvkdWLYZFg7VcEv2aMWk0HIVGQtwFF4m/o0/C
	 zQZ9VKXAhUDCE1BY4Suh0DD+lcHNY5XpkD7G71yeKZDiUJtMWs31zH3k5Llybp6Bmu
	 QwoN0RcXblVDnUCSuIvyqIzS9gfa7KEYuY53jn7CU1AidfjFgvhGsQibUafMNia2tb
	 7OmPAKkfnt5QwTHyNIRYSA/JBI2P97NcDxv+CFyAZ3DAEbpnK6oRuH8hH5Zo/vjcyq
	 tT53rPJXOaU6Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 08C3E58910;
	Tue, 29 Dec 2026 23:15:14 +0000 (UTC)
From: Lewis Lakerink via B4 Relay <devnull+lewis.retsim.com@kernel.org>
Date: Wed, 30 Dec 2026 10:14:38 +1100
Subject: [PATCH 2/2] mailbox: mtk-gpueb: request IRQ with IRQF_NO_SUSPEND
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261230-upstream-mtk-gpueb-mbox-v1-2-e451d8ded5b2@retsim.com>
References: <20261230-upstream-mtk-gpueb-mbox-v1-0-e451d8ded5b2@retsim.com>
In-Reply-To: <20261230-upstream-mtk-gpueb-mbox-v1-0-e451d8ded5b2@retsim.com>
To: Jassi Brar <jassisinghbrar@gmail.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: Nicolas Frattaroli <nicolas.frattaroli@collabora.com>, 
 Venkat Yadlapati <venkat.yadlapati@gmail.com>, 
 linux-mediatek@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
 linux-kernel@vger.kernel.org, Lewis Lakerink <lewis@retsim.com>, 
 stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798586112; l=3116;
 i=lewis@retsim.com; s=default; h=from:subject:message-id;
 bh=5kh5Qd1/OkHRwm1DDKLHi0a4Z07cU5rnkGOeiGnaPD8=;
 b=3L+bwhzLS7AIfOAYcyHocuI/sWwTJl/nbizARcgA25GNHdVW25KJos74MhOJk7w9xOp1g0/05
 apePnhKzTBiC/pBrj7aKKFXomSvIzemBJdmd81fdSSt4zjXChwlDFiI
X-Developer-Key: i=lewis@retsim.com; a=ed25519;
 pk=CexlkDNYh7/WrDMRbcGAlwteGmxj/CqQNuMsW1iGNOs=
X-Endpoint-Received: by B4 Relay for lewis@retsim.com/default with
 auth_id=2048
X-Original-From: Lewis Lakerink <lewis@retsim.com>
Content-Transfer-Encoding: 7bit
X-BeenThere: linux-mediatek@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-mediatek.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-mediatek/>
List-Post: <mailto:linux-mediatek@lists.infradead.org>
List-Help: <mailto:linux-mediatek-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-mediatek>,
 <mailto:linux-mediatek-request@lists.infradead.org?subject=subscribe>
Reply-To: lewis@retsim.com
Sender: "Linux-mediatek" <linux-mediatek-bounces@lists.infradead.org>
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Lewis Lakerink <lewis@retsim.com>

mtk-mfg-pmdomain registers a generic_pm_domain whose power_off() and
power_on() callbacks send synchronous GPUEB IPIs and wait up to 500 ms
for an RX IRQ reply.

During system suspend, genpd_prepare() increments genpd->prepared_count,
which prevents runtime genpd_power_off() from powering down an active
domain and defers power_off() to genpd_suspend_noirq(), after
suspend_device_irqs() has disabled regular device IRQs. On resume,
genpd_resume_noirq() calls power_on() before resume_device_irqs().

Because mtk_gpueb_mbox_startup() requests the mailbox IRQ without
IRQF_NO_SUSPEND, the IRQ is masked during noirq suspend and resume.
mtk_mfg_power_control(mfg, false) then times out inside noirq suspend
and leaves the GPUEB mailbox wedged across resume:

  PM: late suspend of devices complete after 4.821 msecs
  mtk-mfg-pmdomain 4b09fd00.performance-controller: power_control failed: -ETIMEDOUT
  PM: noirq suspend of devices complete after 602.521 msecs
  ...
  PM: suspend exit
  mtk-mfg-pmdomain 4b09fd00.performance-controller: Cannot send sleep command: -ETIME
  mtk-mfg-pmdomain 4b09fd00.performance-controller: eb_off failed: -ETIME
  mtk-mfg-pmdomain 4b09fd00.performance-controller: Failed to set OPP 51: -ETIMEDOUT
  panthor 48000000.gpu: [drm] *ERROR* Soft reset timeout
  ...
  mtk-gpueb-mbox 4b09fd80.mailbox: Try increasing MBOX_TX_QUEUE_LEN
  mtk-mfg-pmdomain 4b09fd00.performance-controller: Cannot send GPUFreq IPI command: -ENOBUFS

Request the IRQ with IRQF_NO_SUSPEND so GPUEB mailbox replies keep
working through noirq suspend and resume. Although IRQF_SHARED is set,
the hardware IRQ (GIC_SPI 608 on MT8196) is dedicated to this mailbox
controller and only shared internally across channels opened in
mtk_gpueb_mbox_startup(), so every action on the line passes
IRQF_NO_SUSPEND (matching drivers/mailbox/mailbox-th1520.c and
drivers/mailbox/imx-mailbox.c).

Tested on a Lenovo Chromebook Plus 14 (google,navi-sku5, MT8196)
running v7.4 with the cabochon/linux rauru-7.3 patches and local
mtk-mfg-pmdomain GHPM/clock fixes: 16/16 s2idle cycles passed with no
mailbox or panthor errors.

Fixes: dbca0eabb821 ("mailbox: add MediaTek GPUEB IPI mailbox")
Cc: stable@vger.kernel.org
Signed-off-by: Lewis Lakerink <lewis@retsim.com>
---
 drivers/mailbox/mtk-gpueb-mailbox.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/mailbox/mtk-gpueb-mailbox.c b/drivers/mailbox/mtk-gpueb-mailbox.c
index 6640ae33bc..c445bcbac7 100644
--- a/drivers/mailbox/mtk-gpueb-mailbox.c
+++ b/drivers/mailbox/mtk-gpueb-mailbox.c
@@ -164,7 +164,8 @@ static int mtk_gpueb_mbox_startup(struct mbox_chan *chan)
 	writel(BIT(ch->num), ch->ebm->mbox_ctl + GPUEB_MBOX_CTL_IRQ_CLR);
 
 	ret = devm_request_threaded_irq(ch->ebm->dev, ch->ebm->irq, mtk_gpueb_mbox_isr,
-					mtk_gpueb_mbox_thread, IRQF_SHARED | IRQF_ONESHOT,
+					mtk_gpueb_mbox_thread,
+					IRQF_SHARED | IRQF_ONESHOT | IRQF_NO_SUSPEND,
 					ch->full_name, ch);
 	if (ret) {
 		dev_err(ch->ebm->dev, "Failed to request IRQ: %pe\n",

-- 
2.53.0.697.g625c4fb2daa



