Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8015E606A336
	for <linux-mediatek@archiver.kernel.org>; Sun, 20 Dec 2026 16:03:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=OlJVh7Mj;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WXU68E/T
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=BmoaLw4Wvb1DIei/OiVmQgkSnr/zo9LEfQVViZkhhlY=; b=OlJVh7MjGW+JUGpIxj49Dj7Mvb
	sJnfmd61zdATPs+NvYhqNmTif5F6Cu3mLSU4d0PSg7zwnkf7MSDZf9xcDg0KSFkDpraiv+q60Lwpm
	ZRffIjZzckabpSJAnzDNLNec52f2BO/UZcvfwKl8+t9NAvnRITXfKtCe46FDZkGzcjxUwKkPc7f6H
	VSGy1Wv64x2nMm5n7XbqCrp2bhnlZcf6D3o58EZ78vhb5zDBQktgql9Arm98qLV4hKGlJQtKtR9kf
	x6xz2fwTuVyOsFp3SsZE8co3ra5a54q8dK/fykW1axp8nIIF6U3jvzWaLMEOztBRKNc3SkixBf1yZ
	3oKuIdKw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfJNN-00000006W6f-0AGN;
	Sun, 20 Dec 2026 16:03:09 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfJNL-00000006W5j-1Rwf;
	Sun, 20 Dec 2026 16:03:07 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id A5A4A61252;
	Sun, 20 Dec 2026 16:03:06 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797782586;
	b=kot+wuorKjbN9JHJr1vEoIfmlbCgxyetnm+U8+SLrwSxYwYewdnZPRdlFnHoI07lZCSI
	 kKWHOXBmJECU1QdrZQHXV0g7RMcPPQ66Fcad0WtOlpT4VB+gfZi7wdh3MA07OHahPIo1R
	 EtWxg8o27w4QejQuSgc0YQrYJp9F+ShOH8blBLOrKI19OssY7hRVFPgFh4ZdqbuyERP5L
	 hZiczljM8H3fxKNvSGmlkckt7np55OCwQigmf9TehPjlqyn8U1EAc4H0gXDdeiGLu0QW/
	 sys/070LOrfKwED0iotlUhmDKnh/ruXtOhuhHw0bCK6tZWc7lza7KR8gsM/fYgQjrng==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797782586;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=BmoaLw4Wvb1DIei/OiVmQgkSnr/zo9LEfQVViZkhhlY=;
	b=sRknEAEXXpyMpSzHaJRM7uS6suewcm/Uy2rELj/72aZF93yMaFy5JDT6GKOTSnVRmYts
	 Am+q80x41VWxbt3FaXVsSw5w3fWuEGOJHhWzz/hDlduHy32o2X0uO2aU8zFBssb5y2HfJ
	 tlNWf2FLIjWdg1GLE3gDeaFtdMDtHSioRK+FXucOeLlXDrVkCBQDIEmgiO4Qmb/FM95dv
	 BxVZJDPCj8/yWnx9aThPC+pXxDGkUrQa8PP+uEjkAyCD+0GrQiUvn9ePHPHR9dkhJ2ibv
	 V3wM+jRc9hUe6yCqwzq4bxWp9C4t+c1Tq/F/NjHDeSWmPjgMznT/gCRIGpUF80sdg5Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id BE6651F000DA;
	Sun, 20 Dec 2026 16:03:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797782586;
	bh=BmoaLw4Wvb1DIei/OiVmQgkSnr/zo9LEfQVViZkhhlY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=WXU68E/TcNbWiWsxgdqtNcxE5hrlOVLVU3KS4bvgYSPlM29eWFoA6qT9pHEemlw2A
	 WQuG2XsDjFUdqgGFNzCnSyr0ry5iy2oPUItI+L5MK6IK+AUPn5aPMUKUwKw00dHuIo
	 UwwyCgxmForB49tX/Jf+je+PXE8ixNlMEC4i+0sDfPqqzDmVHBLV5BS0ZmDNlPpPw0
	 Qx7Bl99ejRpFpdDjBORpja4wUB2kobJJ35H3O7NH6rOuLRM7rm/Arniy940Nk6yzqC
	 +NuvSY9knQkw1bLv/cSiSVZaBmIjFQVV7Fifm+lnX0H/YjfvqFd7XDARe97j5F2tfo
	 yrKr2M8V58CJw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4F3BB55D3A;
	Sun, 20 Dec 2026 16:03:05 +0000 (UTC)
From: Brien Oberstein via B4 Relay <devnull+coderbri.gmail.com@kernel.org>
Date: Sun, 20 Dec 2026 11:03:05 -0500
Subject: [PATCH net-next 1/2] net: ethernet: mtk_eth_soc: do not flush the
 PPE cache after binding an entry
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261220-mtk-ppe-cache-flush-v1-1-a5451d7e5269@gmail.com>
References: <20261220-mtk-ppe-cache-flush-v1-0-a5451d7e5269@gmail.com>
In-Reply-To: <20261220-mtk-ppe-cache-flush-v1-0-a5451d7e5269@gmail.com>
To: Felix Fietkau <nbd@nbd.name>, Lorenzo Bianconi <lorenzo@kernel.org>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Pablo Neira Ayuso <pablo@netfilter.org>
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 Brien Oberstein <coderbri@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797782584; l=3335;
 i=coderbri@gmail.com; h=from:subject:message-id;
 bh=0znjk/9RZE7oX5GIyu0ybwcuLdeGa5mo5G1oaVymVTA=;
 b=8BWESXhLu995U0ObSDnEb7ydRvZoN71cNvWsNhdxyhepM9+xZq2BktmAF7sRON2HwkBnoCYBO
 r25GEQNUiORA7nOaDbGBTsYROg9PCFLQrnzK2C60wEkR3RTU9zA5x7j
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
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Brien Oberstein <coderbri@gmail.com>

__mtk_foe_entry_commit() flushes the PPE's entry cache after every bind.
A commit only ever fills a slot that is not bound: __mtk_ppe_check_skb(),
through which both commit paths go, returns early when the slot already
is. The flush is needed where a bound entry is invalidated or changed,
so that the PPE stops using a cached copy of it, and MediaTek's own SDK
driver flushes only there; it binds without one.

The flush is not free. It drops every cached entry, of every flow, and
the driver issues it while the PPE is working, so with flows binding at
a high rate it runs that often against the PPE's own updates to the
cache. Under that load a long-lived bound flow is relearned: the PPE
starts it over as a new unbound entry in another slot of its bucket and
sends its packets to the CPU until it binds again.

Bind without flushing. An entry the PPE reads in the middle of a commit
is still counted from then on, since commit 6ed628e598a2 ("net:
ethernet: mtk_eth_soc: set MIB counting before a PPE entry binds") sets
its MIB counting bit before the write that binds it.

The relearns were seen on MT7986 with OpenWrt's 6.12 kernel, through a
debug patch that logs every move of a flow entry between hardware
slots. A flow bound at 20,000 packets a second ran ten minutes alone
without one. With 100 new flows a second added around it, each sent
over the bind rate for 1.2 s, bound and torn down, the PPE learned it
again within ten minutes at another slot of its bucket while its own
slot was still bound with it, and twice more created an unbound copy of
it beside the bound slot. An AI coding assistant (Claude) comparing this
driver with MediaTek's SDK driver found that the SDK flushes only after
invalidating or changing a bound entry.

Tested on MT7986 with OpenWrt's 6.12 kernel, with the next patch and
other fixes to this driver. The same run, with 60,000 new flows, kept
the flow bound at its first slot throughout, and the debug patch logged
no move of any flow. Which of the two patches ends the relearns was not
separated: both change the flushes the new flows drive. Without the
flush, bindings still take at once and stay: 20 new flows at 20,000
packets a second were each bound 5 s after starting, with 101,800 to
102,200 packets counted, as on a kernel without these patches, and a
bound flow left idle for 5 to 40 s was bound again when it resumed.
Build-tested on net-next (arm64, W=1, no new warnings). No kernel
selftest covers this hardware. The patch and this message were written
with Claude.

Signed-off-by: Brien Oberstein <coderbri@gmail.com>
---
 drivers/net/ethernet/mediatek/mtk_ppe.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/mediatek/mtk_ppe.c b/drivers/net/ethernet/mediatek/mtk_ppe.c
index c60aac7fcf03..73dd42d47ebb 100644
--- a/drivers/net/ethernet/mediatek/mtk_ppe.c
+++ b/drivers/net/ethernet/mediatek/mtk_ppe.c
@@ -648,7 +648,9 @@ __mtk_foe_entry_commit(struct mtk_ppe *ppe, struct mtk_foe_entry *entry,
 
 	dma_wmb();
 
-	mtk_ppe_cache_clear(ppe);
+	/* No cache flush: the slot was not bound, and the PPE takes up a
+	 * binding written over an unbound entry without one.
+	 */
 }
 
 void mtk_foe_entry_clear(struct mtk_ppe *ppe, struct mtk_flow_entry *entry)

-- 
2.53.0



