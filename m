Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C67D60868E1
	for <linux-mediatek@archiver.kernel.org>; Sun, 13 Dec 2026 08:35:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ODWxbwzd;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y4YgaehT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=PZLx3EGEJLJW4bdp+37ZScupmhrWypM10mP+bOaWfOs=; b=ODWxbwzd9x1Gzn62t5gf/vo5Hz
	W+w18f7ScNdWZ5cLqR3B9z2VogyD4TSPowZ3eBeCrzwgQLmmJFiyYcpg+zim67cmTHbRoCKRFQ0ce
	tXMfiAnho0WccfI+Ke1j42RbP567Ko+KCn7NSVyjVS/CEjp5upAvFHjxCoDCxcoq8Nq9L9P8DoBBE
	8MzCmtvYruZymcM8cWKGtkVIIB8ARZSuKZKor2z7eFtUsmJuEbDtCzSiErGm9xsQR6/6tTcezL18k
	ZGK4RVfqTJbUCKOnNfoFQdbrPHxcn43Q35n4exRfWdcoC+TuArd4tglP1YKcY6UmtNz1ALdQCGV+X
	Ih7ycYGA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcf3F-00000004Cta-3xN0;
	Sun, 13 Dec 2026 08:35:26 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcf1k-00000004Adv-2nTK;
	Sun, 13 Dec 2026 08:33:52 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 10504613B2;
	Sun, 13 Dec 2026 08:33:52 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797150831;
	b=k4rnwVA9hvgwcE0ZpCR+KYZnR8o2QGeTaOwFNZGeCGLhn/xTF7zRqTYUj+J4+3DaeRKD
	 Q35vaL9Ve2m61hKtF6s6wRlxxjpQ0wPSy/U+LnsT+bSwcOKwy/iY8dAxej10d8p58svEl
	 0MAx9wyRNiY0U3E74eghikX5CoFJ188i1HBQudqUFN1Mb/3O6oEJ0FRL4jfDLE3fP45gU
	 8nBgaOxxCH9Q5r0yx9eAby1LdS+q5Al9w9yeTn7Eovwyn3+QHCQHGvhAJMO6KlUbFx+H/
	 XGPnFZcFIkpWd68/j7K4uasquys5nklcXaYxpYqHEsOB30zZdHA34pkiN2MmCXbah3g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797150831;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=PZLx3EGEJLJW4bdp+37ZScupmhrWypM10mP+bOaWfOs=;
	b=jSGDxa/I+uYTfav5nqQi54tQ11+GE98ZeUyO6nkNmx3+2jGjEaOPMLrGDGy4nqvQ/3nA
	 MdbBVVwR8BbBw2Z1Vk/Hq+Fcrjlw3Uw74wIn+ZO3M8t9Ph/dLkRKUX0H/hhtDBgLarMcf
	 KKWQjK7lM36qL7BO+JHsHR6g/0JS7TVMddi1zzYRgER0nJMuXhThPRv1k/qb+Iewcjhr9
	 9ReKAPSJxXr4eP8tLbt9g/gRH6vtpHt1SnoW6mlnUOa8PJDdpRv23EPj6RB+6O46q0Z+F
	 eMSEJGwqePjAT8r2gKWscCYRK1OEFShOjxeoZIvJgy7h2nO9RhRhlxyrjWYp6OkSRMA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 030DF1F01562;
	Sun, 13 Dec 2026 08:33:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797150831;
	bh=PZLx3EGEJLJW4bdp+37ZScupmhrWypM10mP+bOaWfOs=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Y4YgaehTQGApSZBXFKqLU/tRdNZh9nW9R23UooLtjv4KUCPmJV/RnKMfi4ZcY0ohw
	 rIpkkkswY2TE/ZEXvir3U5PdEm0qCaPKZeKHHTl92F6dBz4PX5xE0usVjATH+vKJRo
	 YmPvloOLc8B0Xl99IdP4Vq0ajrNL/W9IVxGVk3eherwf1HN4Fx0QGxuVEjGypFKnPT
	 tQVawuNjFYRMhw7wlkYPKPpjM3RakcLQZwanIL8mwylcRrFJXc7rpyEk6vk++1UE9N
	 H4fa7Gyt/xfhXgJc5I6sLdnU9kb89fvheAhDcWktmoKxTklc2tDPIhVBKB/z2GGPke
	 Ug8dgT0bwpIMQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 84BE4532F1;
	Sun, 13 Dec 2026 08:33:50 +0000 (UTC)
From: Venkat Yadlapati via B4 Relay <devnull+venkat.yadlapati.yahoo.com@kernel.org>
Date: Sun, 13 Dec 2026 14:03:49 +0530
Subject: [PATCH 1/3] spmi: mtk-pmif: Scan all RCS interrupt status
 registers
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261213-aries-spmi-v1-1-1a034162f18d@yahoo.com>
References: <20261213-aries-spmi-v1-0-1a034162f18d@yahoo.com>
In-Reply-To: <20261213-aries-spmi-v1-0-1a034162f18d@yahoo.com>
To: Stephen Boyd <sboyd@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 =?utf-8?q?N=C3=ADcolas_F=2E_R=2E_A=2E_Prado?= <nfraprado@collabora.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Hsin-Hsiung Wang <hsin-hsiung.wang@mediatek.com>
Cc: linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-mediatek@lists.infradead.org, devicetree@vger.kernel.org, 
 phone-devel@vger.kernel.org, Venkat Yadlapati <venkat.yadlapati@yahoo.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797150829; l=2532;
 i=venkat.yadlapati@yahoo.com; s=20261023; h=from:subject:message-id;
 bh=9gSYgvejoh32DHAHPIh1eHTD+RGsbnWWiHE+FbNHoKo=;
 b=UZKQKtp3Dg2rVcG94QFYOS8XUSqg6BRcaL86/N7RjV2oG/eJytzT2C/hF79wF2tNTlw9QF1n+
 PFHJigPbu2uAUcnEj+1+RGKFLvoTg+McupsyBfZZRSEFpAyPzeYjfQv
X-Developer-Key: i=venkat.yadlapati@yahoo.com; a=ed25519;
 pk=e8KStCtEMvUP1Se/riB/KVnDAQFEVR2Dw2PcuA8/eME=
X-Endpoint-Received: by B4 Relay for venkat.yadlapati@yahoo.com/20261023
 with auth_id=1303
X-Original-From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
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
Reply-To: venkat.yadlapati@yahoo.com
Sender: "Linux-mediatek" <linux-mediatek-bounces@lists.infradead.org>
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FORGED_MSGID_YAHOO,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

The RCS interrupt handler only scans the SPMI_SLV_x_EINT registers
between irq_min_sid / 4 and irq_max_sid / 4. These limits are only
updated when an interrupt of a slave is translated, i.e. when a consumer
maps it, so until then only the first register is scanned.

A slave whose RCS interrupt is pending before its driver mapped one
(for example because the bootloader left it pending), or a slave that
has no driver at all, is then never seen by the handler. Its bank is
never acknowledged, and as the RCS interrupt is level triggered it is
raised again as soon as the handler returns IRQ_NONE, until the
spurious interrupt detector disables it.

The handler already acknowledges the banks of the slaves that have no
mapped or enabled interrupt: scan all four status registers so that it
gets to see them, and drop irq_min_sid and irq_max_sid.

Fixes: ab1b3469fc28 ("spmi: mtk-pmif: Implement Request Capable Slave (RCS) interrupt")
Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
---
 drivers/spmi/spmi-mtk-pmif.c | 17 +----------------
 1 file changed, 1 insertion(+), 16 deletions(-)

diff --git a/drivers/spmi/spmi-mtk-pmif.c b/drivers/spmi/spmi-mtk-pmif.c
index 36329eec2bdd..067dd468f8b5 100644
--- a/drivers/spmi/spmi-mtk-pmif.c
+++ b/drivers/spmi/spmi-mtk-pmif.c
@@ -63,8 +63,6 @@ struct pmif_bus {
 	int irq;
 	struct clk_bulk_data clks[PMIF_MAX_CLKS];
 	size_t nclks;
-	u8 irq_min_sid;
-	u8 irq_max_sid;
 	u16 irq_en;
 	raw_spinlock_t	lock;
 };
@@ -495,17 +493,10 @@ static irqreturn_t mtk_spmi_irq_thread(int irq, void *data)
 {
 	struct pmif_bus *pbus = data;
 	struct pmif *arb = to_mtk_pmif(pbus->ctrl);
-	u8 regidx_min, regidx_max;
 	bool irq_handled = false;
 	unsigned int i;
 
-	regidx_min = pbus->irq_min_sid / 4;
-	regidx_min += SPMI_SLV_3_0_EINT;
-
-	regidx_max = pbus->irq_max_sid / 4;
-	regidx_max += SPMI_SLV_3_0_EINT;
-
-	for (i = regidx_min; i <= regidx_max; i++) {
+	for (i = SPMI_SLV_3_0_EINT; i <= SPMI_SLV_F_C_EINT; i++) {
 		u32 val = mtk_spmi_readl(arb, pbus, i);
 
 		while (val) {
@@ -601,12 +592,6 @@ static int mtk_spmi_rcs_irq_translate(struct irq_domain *d, struct irq_fwspec *f
 	*out_hwirq = intspec[0];
 	*out_type = intspec[2] & IRQ_TYPE_SENSE_MASK;
 
-	if (pbus->irq_min_sid > intspec[0])
-		pbus->irq_min_sid = intspec[0];
-
-	if (pbus->irq_max_sid < intspec[0])
-		pbus->irq_max_sid = intspec[0];
-
 	dev_dbg(dev, "Found SPMI IRQ %u (map: 0x%lx)\n", intspec[0], *out_hwirq);
 
 	return 0;

-- 
2.56.1



