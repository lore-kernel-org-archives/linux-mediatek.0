Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F73D606A69C
	for <linux-mediatek@archiver.kernel.org>; Wed, 16 Dec 2026 17:06:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=OsxIQUNa;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D96T74BX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=FzLwK0FGDBoWIpxU7uUwMnuHbjkrF78IkPzpN6m0BgY=; b=OsxIQUNamAErAueN/z1I4Hocpq
	cpx5PDuHeZJpmLf+e+/xAGnglB7f4J77STGG/p64jhv3cCZYSBJmz743k6+Sd3pIFldJfxsQQOvhr
	TRRJ0VXtclVpU2hGnqHRfN48vaLGhTIqobGvlJGqE+68BDk2YW2XBaq3EUrJpdyRj7wZSoAjkjAOF
	H5H1BoruIGNe9MCD3svemuIpeyOXyr2jElNXn7TBcnzAYNYXF15rYE7La1KZsJo+8Q+GDOZoefpEH
	+wR7V/XklkgK8uSHrFBlepJbY/0kqt7S2k8DHTWel14Fs9fHodY3qA6SDu4wBcdV6wZrb8skTN8ji
	GRms6C6Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdsSA-0000000EYld-3Wbc;
	Wed, 16 Dec 2026 17:06:10 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdsRv-0000000EYbR-2hQ9;
	Wed, 16 Dec 2026 17:05:55 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 1B24C62E77;
	Wed, 16 Dec 2026 17:05:55 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797440754;
	b=ujlPcZA9WzAtkyf1evzaEtBI3D2eNM/4fwV/kmnwY9bKShQU6XgVTra2mFLt+iIFu8vg
	 ScCCASFKlUp+odnmyBcc5bOouEFEOEPUQUROJVWj9Jg9d57qnLGSB+rJNQBJshWdqMZPL
	 LRqRsyJymxX5NnG8Zs7joEyD+L6np06CvlvaV4VudS5gjipyyFMkRnwfzBIvUl00W3hQ/
	 MxnjCcpM/JqyJCsF/pVL+MTDeBH/455ICgXNz1qxdnuGXA6knsuCwIssyzw5oBKHFLzGg
	 Sg9x+1kNpVzcE4Tqc5zfS4u0b72ik6wx/nI+KCWb7VqkQ2d5LKxmpxkpG55iVQIal4A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797440754;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=FzLwK0FGDBoWIpxU7uUwMnuHbjkrF78IkPzpN6m0BgY=;
	b=l7IkRSPlKbS2xDy5cGbWB3FzUdXd1v39/dP/u6LVPe7vjMYBaTDNmSSu3AO+Kn4arQCz
	 x2vf20unkoJjUprCl8Lwljf/VPIw8aI/McWD57MuQsKsnWCzezzFTR7TeBL8putVB1t0X
	 P5QG4ZrhY8YwwtxumnPiwtLtWc4iaVpQN5WnVU+F6QJr4t2DaF67LgyX07zERDPAafur6
	 5y8rFh4JNaLqqYHunnk4Qa+IXFBfryY9282Uaro7GyFQCFL37Ias3Drwj6YxTRA9/Kv30
	 MdXKRDCcuMv8ssRGvfTzksmzdPu6gHSCrBbLuqBBV7fbzCfnEyfXOuvFM9GbHtFbf4A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 297FB1F01567;
	Wed, 16 Dec 2026 17:05:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797440754;
	bh=FzLwK0FGDBoWIpxU7uUwMnuHbjkrF78IkPzpN6m0BgY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=D96T74BXV5JlskhjuM2cpHF4wwbV5BTqvUsqXBtZmqL+TcR9L+aWc5kywA9FSZtWM
	 xLNSCs0brTJ6kPHiAptUqzH5KMXc2sd2LhHpAhySN7U2qw/jaKHjsnY6VY4o1D1H2X
	 oWi344prBELfKIFyxrcxKB1CTbcYaFhSa5mA/tkyWgyFynUugiyV749iKgsMiAwO0D
	 RkYyIcfRI2JmAEBKXrLe/LSzMlOhG4CML6LAuyjN1NSFKC4ooq+4We0+JPJQE/Auca
	 7Os1NGuX9ZtUHzU4yJFas3rxazzKLPcf/M2d2Hfx1SBGQN7AHFhWBK3qOGHaog0vTa
	 KuB39m8G0fMnA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A9DF454829;
	Wed, 16 Dec 2026 17:05:53 +0000 (UTC)
From: Brien Oberstein via B4 Relay <devnull+coderbri.gmail.com@kernel.org>
Date: Wed, 16 Dec 2026 12:05:54 -0500
Subject: [PATCH net-next v2 2/2] net: ethernet: mtk_eth_soc: set MIB
 counting before a PPE entry binds
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261216-mtk-ppe-mib-counting-v2-2-9c013ce46845@gmail.com>
References: <20261216-mtk-ppe-mib-counting-v2-0-9c013ce46845@gmail.com>
In-Reply-To: <20261216-mtk-ppe-mib-counting-v2-0-9c013ce46845@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797440752; l=3201;
 i=coderbri@gmail.com; h=from:subject:message-id;
 bh=WIVElyzTRQ0RaTx9c4H/xiITxhSLzxYCQCjt7h1ZXWI=;
 b=SJQVe7bhBBVVoGgnSqqaeMxuJoc8bHPxp9djxljYcAKTJvaTVpZ2YZhOSoZTi5IU/BEJUsyCk
 2RWhSLTGZY1CHY39YKeck5n09CPIsRyz5CzTyTNlZHBjhD9a2O/BJdz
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
X-Spam-Status: No, score=-20.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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

Set the bit in the entry before it is copied into the table, as
MediaTek's own SDK driver does, so an entry is counted from the moment
it binds. The bit goes into the entry rather than the table's copy
because mtk_foe_entry_ib2() finds ib2 from the packet type in the ib1
it is given, and until ib1 is written, the table's copy holds the type
of the slot's previous entry.

The order also matters beyond this window. MediaTek's driver does not
clear the PPE cache after binding a new entry, and a change that brings
this driver in line with it would leave an entry read mid-commit
uncounted for as long as the PPE keeps it cached. With the bit written
first, no such entry exists.

The issue was found by an AI coding assistant (Claude) comparing this
driver with MediaTek's SDK driver. It has not been triggered, and no
reproducer was written: the window is a few stores long.

Build-tested on net-next (arm64, W=1, no new warnings). In the
generated code only __mtk_foe_entry_commit() changes, where the ib2
store now precedes the copy into the table. Tested on MT7986 with
OpenWrt's 6.12 kernel, with other fixes to this driver: every freshly
bound test flow had the counting bit set in its entry's ib2, and its
packets were counted, before and after a stop and start of the PPEs.
No kernel selftest covers this hardware. The patch and this
message were written with Claude.

Fixes: 3fbe4d8c0e53 ("net: ethernet: mtk_eth_soc: ppe: add support for flow accounting")
Signed-off-by: Brien Oberstein <coderbri@gmail.com>
---
 drivers/net/ethernet/mediatek/mtk_ppe.c | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/drivers/net/ethernet/mediatek/mtk_ppe.c b/drivers/net/ethernet/mediatek/mtk_ppe.c
index 0601be5a8997..c60aac7fcf03 100644
--- a/drivers/net/ethernet/mediatek/mtk_ppe.c
+++ b/drivers/net/ethernet/mediatek/mtk_ppe.c
@@ -632,19 +632,20 @@ __mtk_foe_entry_commit(struct mtk_ppe *ppe, struct mtk_foe_entry *entry,
 					 timestamp);
 	}
 
-	hwe = mtk_foe_get_entry(ppe, hash);
-	memcpy(&hwe->data, &entry->data, eth->soc->foe_entry_size - sizeof(hwe->ib1));
-	wmb();
-	hwe->ib1 = entry->ib1;
-
 	if (ppe->accounting) {
 		if (mtk_is_netsys_v2_or_greater(eth))
 			val = MTK_FOE_IB2_MIB_CNT_V2;
 		else
 			val = MTK_FOE_IB2_MIB_CNT;
-		*mtk_foe_entry_ib2(eth, hwe) |= val;
+		*mtk_foe_entry_ib2(eth, entry) |= val;
 	}
 
+	hwe = mtk_foe_get_entry(ppe, hash);
+	memcpy(&hwe->data, &entry->data, eth->soc->foe_entry_size - sizeof(hwe->ib1));
+	/* the rest of the entry must be visible before ib1 binds it */
+	wmb();
+	hwe->ib1 = entry->ib1;
+
 	dma_wmb();
 
 	mtk_ppe_cache_clear(ppe);

-- 
2.53.0



