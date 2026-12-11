Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85F2D606A329
	for <linux-mediatek@archiver.kernel.org>; Fri, 11 Dec 2026 18:28:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=oEBKvETF;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g8OkhLBC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=6A6TKvhntpY06BAs3IsQmDyNdticMFszhKf2nTFgqO4=; b=oEBKvETF8iQBmmbTbOw8d0ppF2
	P7L97VtuQrTml9WRCZez1ZQLPxcV8lfPceIF8KjkwlRadxq+AxJfNPtapoGP/1+6q3+j/KKw5SJvk
	iAMSjxqDPd6BdoS7LxnDyAJ3molcytQYGm/zh1ymJgLLJHnWurnU0ytdHTVR09S0RbLze3EG+jpGH
	1rFA4BatQZnL2n/SITCkDT+Jm6RvhJ0JUVwkp3q5GbG7r082bw/L14H5lh9Kt3xbyrHbXORlMJiNE
	wWsc0no/hp//5kMoDEoax1k13YPLm4C2TawpyXlvXSSblEUdfafkK7QI0VeaOOS2+/R45K79sD1hD
	WRxJnHoA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc5Lj-00000001gXK-101S;
	Fri, 11 Dec 2026 18:28:07 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc5Ld-00000001gVV-44Bo;
	Fri, 11 Dec 2026 18:28:04 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 6A4D061FB4;
	Fri, 11 Dec 2026 18:28:01 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797013681;
	b=Ind2O3YknjzjaPiMLnfOCIIySKz7qRYtUa/vFi8OOGsehBmm9Q7Xpg5B2QEeAUq6CZh2
	 rXq7LrTe5UrHp8fvEDn6QMjlJEG/xd+6Zcwf9bDZZQk5U3FdZy+dgGXaqr/Z3VfEkSVEl
	 0OltGnyIydSRYPwFnPKDeWKzbY0D1r2r7TL+8NgZwNDuB3YVYoRE75NgvDY7BNjBn+A3a
	 eCHcI9cOxtRbk7XSS3i/0Tx+aAWor1CRM2/d7AWeHkaa5vsUKtyKn3HigxPL96Bc1svnM
	 b5K5jyeHbvbNsyO7B/hfkvENzfsmHSD2mactigS3qqkJJ4y8/7zGCzuR9cg+8uPBUMA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797013681;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=6A6TKvhntpY06BAs3IsQmDyNdticMFszhKf2nTFgqO4=;
	b=DrBe6D0Kj/88iANWLPxaNPxdWx1fS70pjPUMdk7UWNVAEM2XT4nHPKNyjV/ev8bFjBAu
	 lATTJs0ouGIQtZTEeB43naZynRm8raFYXy4tGVBm7N3AHxPkO5S1p6K+XKtG1ye7v72GE
	 LjFlbDavKv2qZrTHqRwppmt4OGs0OzsXDb5d/MPELbi9QiEnpI6OjSEF5noCWgETTfWu5
	 VB4Nciy1sAgfvCn+2dgQJY6dpQkvUC0Az4Xrj8UfPQS63iIJfwhOvcAwg+qLVK8/FX0bm
	 rdUiGslN4QLnppiLp7zTLzUe9Z7svANrU0rk8nU3ToA7a/amE6r7qF6aIGM1h25iQgQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 8D9BF1F01564;
	Fri, 11 Dec 2026 18:28:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797013681;
	bh=6A6TKvhntpY06BAs3IsQmDyNdticMFszhKf2nTFgqO4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=g8OkhLBC7woNE2/2dT6yilRCDVmQXdfyGI9+ybV0C90Lr9uaup7l7qfrfDP4O4C9E
	 5dpVsMb+deIqcwIBWD2vqBGKfFiEgyKUKkK1hlXItMBaJWP9lVk+kUb4gNRpVxn9pB
	 sOQy6L/mLAa/csCh1pD6ldupDFvnJrsNEyKeJxxlWZzzOdmWdW2M4voUSrtRNtytse
	 mk5POKKY6VfMCiMqSpmw6yhZyE1wuYzCykCvOaOLXDFqvKmJ8mEPObuYrUcCN5UEbc
	 149BukPwmlD5RJ1PB8TdhhgWwcOLC3XMSOlXbpun5WolAnyrWjSjg/Rg7os2yLz9nN
	 IW5vUfRRiHo1g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 18355529A7;
	Fri, 11 Dec 2026 18:28:00 +0000 (UTC)
From: Brien Oberstein via B4 Relay <devnull+coderbri.gmail.com@kernel.org>
Date: Fri, 11 Dec 2026 13:28:01 -0500
Subject: [PATCH net-next 2/2] net: ethernet: mtk_eth_soc: set MIB counting
 before a PPE entry binds
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261211-mtk-ppe-mib-counting-v1-2-ed2b00f6ffc3@gmail.com>
References: <20261211-mtk-ppe-mib-counting-v1-0-ed2b00f6ffc3@gmail.com>
In-Reply-To: <20261211-mtk-ppe-mib-counting-v1-0-ed2b00f6ffc3@gmail.com>
To: Felix Fietkau <nbd@nbd.name>, Lorenzo Bianconi <lorenzo@kernel.org>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Daniel Golle <daniel@makrotopia.org>
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 Brien Oberstein <coderbri@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797013679; l=2788;
 i=coderbri@gmail.com; h=from:subject:message-id;
 bh=NcrsXhvSog3+56hYoDWL0T6Xg7zBTo08HOHV3OFcVMc=;
 b=XMZvMBKz2q63TMjBq2jf8cmgeZYL1IwAxJxOmibtba8I4SYf5KCLpD0r4eEwBTIbt6KrR3DJ2
 DaCrfxR1D13CraDrMrWhYuM3540BO2HyPsggKpNgTjQ2VooGada11yS
X-Developer-Key: i=coderbri@gmail.com; a=ed25519;
 pk=21O24+mkya41Nqc3fL/I1otkl/+rxkd8PN7Bikxqfh0=
X-Endpoint-Received: by B4 Relay for coderbri@gmail.com/default with
 auth_id=1844
X-Original-From: Brien Oberstein <coderbri@gmail.com>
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
Reply-To: coderbri@gmail.com
Sender: "Linux-mediatek" <linux-mediatek-bounces@lists.infradead.org>
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Brien Oberstein <coderbri@gmail.com>

__mtk_foe_entry_commit() writes the entry's body, then ib1, which binds
it, and only then sets the MIB counting bit in its ib2. If the PPE reads
the entry between the ib1 and ib2 writes, it forwards the flow's packets
without counting them, and they are missing from the byte and packet
counts the driver reports to the flowtable, and from there to conntrack.
That lasts until the cache clear that ends the commit makes the PPE read
the entry again, so only a few packets can be missed.

Set the bit with the rest of the body, before the barrier that orders
the body ahead of ib1, as MediaTek's own SDK driver does, so an entry is
counted from the moment it binds.

The order also matters beyond this window. MediaTek's driver does not
clear the PPE cache after binding a new entry, and a change that brings
this driver in line with it would leave an entry read mid-commit
uncounted for as long as the PPE keeps it cached. With the bit written
first, no such entry exists.

The issue was found by an AI coding assistant (Claude) comparing this
driver with MediaTek's SDK driver. It has not been triggered, and no
reproducer was written: the window is a few stores long.

Tested on MT7986 with OpenWrt's 6.12 kernel, where this patch has run
with other fixes to this driver. Newly bound flows were counted as on a
kernel without them: 20 flows at 20,000 packets a second each had
101,800 to 102,200 packets counted 5 s after starting. Build-tested on
net-next (arm64, W=1, no new warnings). In the generated code only
__mtk_foe_entry_commit() changes, where the ib2 store now precedes the
barrier and the ib1 store. No kernel selftest covers this hardware. The
patch and this message were written with Claude.

Fixes: 3fbe4d8c0e53 ("net: ethernet: mtk_eth_soc: ppe: add support for flow accounting")
Signed-off-by: Brien Oberstein <coderbri@gmail.com>
---
 drivers/net/ethernet/mediatek/mtk_ppe.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/mediatek/mtk_ppe.c b/drivers/net/ethernet/mediatek/mtk_ppe.c
index 962d8ab2b216..e803896f36d8 100644
--- a/drivers/net/ethernet/mediatek/mtk_ppe.c
+++ b/drivers/net/ethernet/mediatek/mtk_ppe.c
@@ -634,8 +634,6 @@ __mtk_foe_entry_commit(struct mtk_ppe *ppe, struct mtk_foe_entry *entry,
 
 	hwe = mtk_foe_get_entry(ppe, hash);
 	memcpy(&hwe->data, &entry->data, eth->soc->foe_entry_size - sizeof(hwe->ib1));
-	wmb();
-	hwe->ib1 = entry->ib1;
 
 	if (ppe->accounting) {
 		if (mtk_is_netsys_v2_or_greater(eth))
@@ -645,6 +643,8 @@ __mtk_foe_entry_commit(struct mtk_ppe *ppe, struct mtk_foe_entry *entry,
 		*mtk_foe_entry_ib2(eth, hwe) |= val;
 	}
 
+	wmb();
+	hwe->ib1 = entry->ib1;
 	dma_wmb();
 
 	mtk_ppe_cache_clear(ppe);

-- 
2.53.0



