Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3062A606A685
	for <linux-mediatek@archiver.kernel.org>; Thu, 31 Dec 2026 19:04:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fuLBCSc1;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U8zQfm/Y
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=GwRt6YyaOfvj3cvnpgedsjTxSz+AXA0Z/yXTsAsP4WM=; b=fuLBCSc1MrrpCILVIdf5DyfYJd
	+ZYC3YF/vx3HnIFNo2L1g3Zt9uJSGKw1d1viR7QYl7HuRsDdFCGdqtOWrHjXCLMf2jK5HzBcrFJ6L
	1nlWG6ebEWzS5v92+pP97vHaHsmHBhgQC4h65BChpfFPcjOClxIxeypBkNc2NPV1tWU1KSVO+/gjR
	o8svTboAVB56yqnHh9P/VX6uRMVEF4zBRavbJsNbiJAxzYWBO3i7V8n5Cm+R7i/kK6uig4qIiARzB
	S/I+ekQ5U8RTqipu3XkNWM6DXguxlnzxiFv4/vBfnzVCNdwcbAZuuzVKReK31tS1sBumCORRHF5py
	KiHcosiQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjLRv-00000000RUW-3aA1;
	Thu, 31 Dec 2026 19:04:31 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjLRj-00000000RNU-129K;
	Thu, 31 Dec 2026 19:04:19 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id AC4F460E70;
	Thu, 31 Dec 2026 19:04:18 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798743858;
	b=ZkgwTeuVikXIiiiocNQnss7urOe8JqnduPlSRjQRRdrHfQbPuhOOWrn+TH1hAEEEJw4v
	 udf76uMFMu/LBg5Eyjndy02b270K+SW0AvOcLlV9dIzD5VtT+k5234AdBhTGHNNIkn1q5
	 Rft+CpSHaBGPDXFrrfGhdlV1C7p8fetAqB3ve6guEgYUT7lj7jnYFgHg1RHN4JutHSR/q
	 b+0bnmGdSzWBCj0CHocxAhRVY9KUJEX4zosqJvjzvPmoJ832OJv+QATkGuMdJNeuf8iVa
	 psmtoz5PPn190igLPkq0DHFg0tYKHuacZ/Z/3Ie08b0AdNrrIonwDdVjGA5JSsfPhWw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798743858;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=GwRt6YyaOfvj3cvnpgedsjTxSz+AXA0Z/yXTsAsP4WM=;
	b=lE2yzKeXy82/xT9H7VWPxpd49RpXzYuQcBggnnS9Ifb5AbIBZ0yuN23tYN8yYsFDOJZS
	 LywHWYHplnmWvwi9XvAEHsKub8JCAXncZQyfKBYwPt7XzABRYPdKky45hmePHIJiWPEFO
	 u40nUsdgGzmjIwfiajp79Rk6yoKQz5V4G/qhpIfWWXJxneFPqbElv9W5dYiOxwv6q4OqC
	 GILW3Bm/3Ajdaf62xpJcqx7cj94ETPeVhstdetHkKE9xPPUpy7L+CkzdaQgV/GrK0ESHp
	 8P0kEl/1G0zVHo8XSUP0HBmV51OoPqr0Xyeh5E6kEOzMw2Fnnx7IHpl5K0WDzKVqQZw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id BA29E1F000D0;
	Thu, 31 Dec 2026 19:04:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798743858;
	bh=GwRt6YyaOfvj3cvnpgedsjTxSz+AXA0Z/yXTsAsP4WM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=U8zQfm/YKHIZXIvvqJIIJo1lYpQA9uP2Q1+VwdQrQYw5D33qUzg9xp29mmubNcPEB
	 q/D1ZIoq+BHiFiEuOdPMPRmH8XBV/rrNWXKndBNld2WIpm+RcLwKhHZ+wBzOkCx2x7
	 S3oRSxuV/Zo3zXWDoaIG+0oZp25yXQkcIAJvI0SLNHg0Bb9LWY0QqE+kodSXxMrKVf
	 A+iRM1LBmtpoWQM/tTyIqxeE7oJiGHkbaia1zSp2ND8lIKesvjfG5rivj1bwORJKFz
	 fIZxG0R6rzSMYU81SFPPF2tyWrqBzrwnbKwZ9yD0dUBOk3eWhgNUZIeyUZV4dCia2/
	 AFdZ+Fur0uIwg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 45CBA54E57;
	Thu, 31 Dec 2026 19:04:17 +0000 (UTC)
From: Gleb Pesin via B4 Relay <devnull+dormancygrace.gmail.com@kernel.org>
Date: Thu, 31 Dec 2026 19:04:15 +0000
Subject: [PATCH net 2/3] net: ethernet: mtk_eth_soc: report lastused only
 for bound flows
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261231-mtk-ppe-flow-fixes-v1-2-4db1d50e6e8e@gmail.com>
References: <20261231-mtk-ppe-flow-fixes-v1-0-4db1d50e6e8e@gmail.com>
In-Reply-To: <20261231-mtk-ppe-flow-fixes-v1-0-4db1d50e6e8e@gmail.com>
To: Felix Fietkau <nbd@nbd.name>, Lorenzo Bianconi <lorenzo@kernel.org>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Pablo Neira Ayuso <pablo@netfilter.org>
Cc: Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 netfilter-devel@vger.kernel.org, netdev@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-mediatek@lists.infradead.org, Gleb Pesin <dormancygrace@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798743855; l=3108;
 i=dormancygrace@gmail.com; s=netdev; h=from:subject:message-id;
 bh=kK6bXwi1iMRc6z+sxcaiBQOHZIExSSH27IskWmmVDCo=;
 b=snhldxV8dMmPMvJzls4FBC95JkkFPRVP9WsuwrjUMRghaFjVb1V9pEjSpDMhAV2/59K2of7vP
 JNvhTZFGUwQDQrj/yn4iCaNHN3Sdy1ZCLvEsolpk3/cOtaofZZz0Th/
X-Developer-Key: i=dormancygrace@gmail.com; a=ed25519;
 pk=A9dcnfxBrYDlj5dPQTucdRt6lwNSvfpq1s18faLUrSk=
X-Endpoint-Received: by B4 Relay for dormancygrace@gmail.com/netdev with
 auth_id=1799
X-Original-From: Gleb Pesin <dormancygrace@gmail.com>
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
Reply-To: dormancygrace@gmail.com
Sender: "Linux-mediatek" <linux-mediatek-bounces@lists.infradead.org>
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Gleb Pesin <dormancygrace@gmail.com>

mtk_flow_offload_update_stats() derives lastused from the timestamp in
the driver's copy of the FOE entry. That copy only gets a timestamp when
the entry is written to the hardware. For a flow direction that the PPE
never bound, such as the reply direction of a one-way UDP stream, the
timestamp is zero and the idle time is the whole PPE uptime.

lastused then is jiffies minus the uptime, which is a constant near
INITIAL_JIFFIES. On a 32-bit kernel, once jiffies has wrapped five
minutes after boot, this value is larger than the lastused of the bound
direction when the flowtable compares them as u64. The flow timeout is
then set from it and lies in the past, so the flow is torn down and
offloaded again every few seconds.

Report lastused only while the hardware has the flow bound, and leave it
unset otherwise.

Seen on a WE826-T2 (MT7620A, 32-bit MIPS) with an out-of-tree MT7620
PPE port of this driver: from 300 seconds of uptime on, every one-way
UDP flow was removed and added again every 4 seconds. TCP flows, which
bind both directions, were not affected. With the change four UDP flows
of 40 seconds each, started after 370 seconds of uptime, were offloaded
once each. The problem does not show on a 64-bit kernel; an MT7981
board runs with the change without regressions.

This change was written with Claude (claude-fable-5-2).

Fixes: 502e84e2382d ("net: ethernet: mtk_eth_soc: add flow offloading support")
Signed-off-by: Gleb Pesin <dormancygrace@gmail.com>
---
 drivers/net/ethernet/mediatek/mtk_ppe.c         | 5 +++++
 drivers/net/ethernet/mediatek/mtk_ppe_offload.c | 5 +++--
 2 files changed, 8 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/mediatek/mtk_ppe.c b/drivers/net/ethernet/mediatek/mtk_ppe.c
index c60aac7fcf03..1519ab498052 100644
--- a/drivers/net/ethernet/mediatek/mtk_ppe.c
+++ b/drivers/net/ethernet/mediatek/mtk_ppe.c
@@ -818,6 +818,11 @@ int mtk_foe_entry_idle_time(struct mtk_ppe *ppe, struct mtk_flow_entry *entry)
 {
 	mtk_flow_entry_update(ppe, entry);
 
+	/* The timestamp is only valid while the hardware has the flow bound. */
+	if (entry->type == MTK_FLOW_TYPE_L2 ? hlist_empty(&entry->l2_flows) :
+					      entry->hash == 0xffff)
+		return -ENOENT;
+
 	return __mtk_foe_entry_idle_time(ppe, entry->data.ib1);
 }
 
diff --git a/drivers/net/ethernet/mediatek/mtk_ppe_offload.c b/drivers/net/ethernet/mediatek/mtk_ppe_offload.c
index a947c354a75f..1b9a964a6a71 100644
--- a/drivers/net/ethernet/mediatek/mtk_ppe_offload.c
+++ b/drivers/net/ethernet/mediatek/mtk_ppe_offload.c
@@ -532,10 +532,11 @@ mtk_flow_offload_update_stats(struct mtk_eth *eth, struct flow_cls_offload *f,
 			      struct mtk_flow_entry *entry)
 {
 	struct mtk_foe_accounting diff;
-	u32 idle;
+	int idle;
 
 	idle = mtk_foe_entry_idle_time(eth->ppe[entry->ppe_index], entry);
-	f->stats.lastused = jiffies - idle * HZ;
+	if (idle >= 0)
+		f->stats.lastused = jiffies - idle * HZ;
 
 	if (entry->hash != 0xFFFF &&
 	    mtk_foe_entry_get_mib(eth->ppe[entry->ppe_index], entry->hash,

-- 
2.53.0



