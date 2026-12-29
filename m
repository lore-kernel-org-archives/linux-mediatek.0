Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42E1B606A6A9
	for <linux-mediatek@archiver.kernel.org>; Tue, 29 Dec 2026 23:15:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=HgvOi2dW;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KQzWfIcU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=RudoI4zayAaBUlCalZ7fAxohrib9cckidxMpKyZazPY=; b=HgvOi2dWvNISZ8ZW1SUEndiO3Q
	5CrwK0OVthLqZ62VpGbWvfA4VW370kPpvX3LQ8q4m79EPCiSssrbaGFt/xDmuyIUo9JQd5Yjo7ASq
	Fk6qR5KtXaGJLOWOtHk3PfNum/Rq++wCg/WmmKm/ApukUuwsGJHNjMxsM7jXayqf3BbWXrjuQqQqT
	CUJPVov64PeuSu4aaUPFzSyesphGNG7x69A4Hdf6oTHkx+a7fquvdFFq8eug7qcS9qyJ9SLAbOdfh
	DSpf6W6CmrccOmTUkA92FFWaQ/uTb/weNLR3W7y0m6YLq+9O1LTSbCtS13Bp1YYwnP0Uo9shqltj3
	6u9zfNIg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xigPU-00000004kZ0-2ckl;
	Tue, 29 Dec 2026 23:15:16 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xigPT-00000004kYa-20T8;
	Tue, 29 Dec 2026 23:15:15 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D62C343C17;
	Tue, 29 Dec 2026 23:15:14 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798586114;
	b=QN710XT6V6MfelPGgXRxle7vfXWIJWHcvzkr5o3G1UI1o+XwjA5VGo8ODrZ1KvBTEzMn
	 z9cMEsfvxC6SHqyJLIjRmu903d1EDKROUh7mLjRHoAJS6QQiLGXerNTTqlqVD3xNHeS5L
	 37cNc7RxtoaiB3QgZEP331fP31wsy5DSsggs4WfCV6DIoOUCszvzjl7JhaqGRNn6celnP
	 2v0utcotcNloD5ofENGmVD2n7LRH1gQH09DBlDmDPXUmCIjJSi3z+TOxcCShVe23Awhav
	 Zqw/ln9TlJrUHQFPA2Fwaz5HH7jPyk/FVTFfKh1oRlSwQNry5XHDyvYF68/FB4Dfxeg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798586114;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=RudoI4zayAaBUlCalZ7fAxohrib9cckidxMpKyZazPY=;
	b=vJaxdGlt0BS42f29B4mm8PRucoetJxzRE/ZrikHj0ZM2B/6WkHTrkzI1EWG23r/5SO59
	 c7XAnCtRDI3SqqEFKceroWcAgWx39eanKnaltGWiP904HOnWFC/1mU8+2wqrSWVb4eHWC
	 NWfRgZuJ6mxie483l4fZgd247+u/U9nb7nCN08lyemuPpTfmmbLkLTE6Cp5TmbUYPEKj5
	 h4CbgIfA4IY+okM+WQFh0qWXjfG/C9K/xDDlmg4mobyq+eM396BpPhhNYNXXWkDMpta9G
	 EI9dMTvKn4nurZUeZ4Xwlkiv/cVhUkGFyVxER8yWt3YFFC5EUnOrxMjT+vmkXfkK+HQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 318921F000DB;
	Tue, 29 Dec 2026 23:15:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798586114;
	bh=RudoI4zayAaBUlCalZ7fAxohrib9cckidxMpKyZazPY=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=KQzWfIcUmRu3ezgJL5mMAX6logArM6iYCIZgF8QNPJUmU86t7FMThOv+GyA2cxzih
	 02T799hYKNiwlW6chw/dNaepb0Iww23rnIj84gHziip1cOPi0qUOwECoLEkMHKZ51P
	 lj2U3rHV5e6mjsdYcRPrHfhCT7RnyDHZosYcd6JSt3jlRPmeUlDYqeTUYcgNM1UGpe
	 2JZdX9uWqgw2eI69QivjJcU5NWUGRMjobUpxNs3bZken6yiOgtQWSlq9dNQazpZ0nW
	 q0zwZ3akxCTcvNSyCw4kdXGHmykw4wrDU5noZxlKlI9wWBKZWaK9r2flIhJOj0quyl
	 2vtC1Eam9lFSw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8716A5890C;
	Tue, 29 Dec 2026 23:15:13 +0000 (UTC)
From: Lewis Lakerink via B4 Relay <devnull+lewis.retsim.com@kernel.org>
Subject: [PATCH 0/2] mailbox: mtk-gpueb: fix rx_status race and noirq
 suspend IRQ
Date: Wed, 30 Dec 2026 10:14:36 +1100
Message-Id: <20261230-upstream-mtk-gpueb-mbox-v1-0-e451d8ded5b2@retsim.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQrCMBBG4auUWTvQRrTqVcRFE//UUdKGTCKF0
 rsbdfkt3ltJkQRKl2alhLeozFNFt2vIPYZpBMu9mkxrjp3Zt1yi5oQhcMgvHmOB5WDnheHP/eH
 kXW/hqNYxwcvyO19vf2uxT7j83dG2fQAbOyG/ewAAAA==
X-Change-ID: 20261230-upstream-mtk-gpueb-mbox-ef9758fc7bec
To: Jassi Brar <jassisinghbrar@gmail.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: Nicolas Frattaroli <nicolas.frattaroli@collabora.com>, 
 Venkat Yadlapati <venkat.yadlapati@gmail.com>, 
 linux-mediatek@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
 linux-kernel@vger.kernel.org, Lewis Lakerink <lewis@retsim.com>, 
 stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798586112; l=2325;
 i=lewis@retsim.com; s=default; h=from:subject:message-id;
 bh=TAJV5NPBIIo3LCLc6vILf3JpoK8chE2GUzgXXpoIxRM=;
 b=MG5RmI8OnWuo4dzRlVzlzBy2iO+fp4eWK+rZ4Xc2iv3xeYXk6fi1sWf8X8lbuFPs7lcnmodVN
 emfB8Xow81IDc4OC3EZ9LNYiEsRnbcrzangU2UFtWs6gosSiYjMQV6w
X-Developer-Key: i=lewis@retsim.com; a=ed25519;
 pk=CexlkDNYh7/WrDMRbcGAlwteGmxj/CqQNuMsW1iGNOs=
X-Endpoint-Received: by B4 Relay for lewis@retsim.com/default with
 auth_id=2048
X-Original-From: Lewis Lakerink <lewis@retsim.com>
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

Hi all,

This series fixes two bugs in mtk-gpueb-mailbox that I ran into while
getting s2idle working on a Lenovo Chromebook Plus 14
(google,navi-sku5, MT8196):

1. mtk_gpueb_mbox_thread() clears ch->rx_status after calling
   mbox_chan_received_data(), which races against back-to-back IPIs
   from woken callers and can leave a stack-allocated message pointer
   stranded in chan->msg_data[].
2. mtk_gpueb_mbox_startup() doesn't pass IRQF_NO_SUSPEND, so
   mtk-mfg-pmdomain power_off() / power_on() IPIs time out inside
   genpd_{suspend,resume}_noirq() once suspend_device_irqs() masks the
   mailbox IRQ.

Regarding the pending MT6983 GPU series, Venkat Yadlapati's December
2026 submission ("mailbox: mtk-gpueb: Add MT6983") adds a per-variant
irq_no_suspend flag for MT6983 only. Since MT8196 hits the same
genpd_suspend_noirq() timeout, patch 2 passes IRQF_NO_SUSPEND
unconditionally so MT8196 and stable kernels get the fix too, and the
MT6983 series can drop the variant flag if this lands first.

I compile-tested both patches individually on vanilla v7.4 with
ARCH=arm64 LLVM=1 W=1 and got zero warnings, and boot-tested this exact
series on the MT8196 Chromebook running v7.4 with the cabochon/linux
rauru-7.3 patch stack and local mtk-mfg-pmdomain GHPM/clock fixes
(details in each patch). I haven't tested full s2idle on vanilla v7.4
without those mtk-mfg-pmdomain fixes.

Following Documentation/process/generated-content.rst, I used an AI
coding assistant to help audit the mailbox/genpd concurrency paths,
suggest the atomic_cmpxchg() refinement, draft the commit messages and
cover letter, and run the clean v7.4 build and checkpatch checks. I did
all the hardware debugging and testing on my MT8196 Chromebook, and I've
reviewed every line of the patches myself.

Thanks,
Lewis

Signed-off-by: Lewis Lakerink <lewis@retsim.com>
---
Lewis Lakerink (2):
      mailbox: mtk-gpueb: clear rx_status before mbox_chan_received_data()
      mailbox: mtk-gpueb: request IRQ with IRQF_NO_SUSPEND

 drivers/mailbox/mtk-gpueb-mailbox.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)
---
base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
change-id: 20261230-upstream-mtk-gpueb-mbox-ef9758fc7bec

Best regards,
--  
Lewis Lakerink <lewis@retsim.com>



