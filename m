Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D68D60A3838
	for <linux-mediatek@archiver.kernel.org>; Wed, 23 Dec 2026 00:34:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Xu96/PzM;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GsddyhLG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Cc:Reply-To:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:To:In-Reply-To:References:Message-Id:Content-Type:
	MIME-Version:Subject:Date:From:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=WPI81DnA0a/8J8G3kLgp+bjuAjqwr9l41ZW/Lws41RI=; b=Xu96/PzMQId1/LLWyhRRMj5msm
	clyAU372MAMWMyoerixFJfvU5bJ3ab3SjJnkBEV31aN3pQN7xx8bTyTNykWuuzXNZobsKj25DiVDO
	UMw+o0XQ2DUx0MCoYrmpPoUg6beb6DvTVGUtoudZ16L9mEpHgLq66NhmftYqURw4r+RuPuOufAhX9
	5v/ZulDp/AK3ZNPlC0SFXVlmQIwzPJu1Xf1f1ZmRSrKv+EuatHETwLJxsc90dlhB6XBKX6lml+bKC
	odcr9DZTpXVOlOh7qk6pDDoSOQbo04K+Z+vvic44dZetOt1+vG0EdwuWUeTuCv+K8eZqzy6x5qwE8
	i7ssy9tA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgAJD-0000000BrkS-1FH4;
	Wed, 23 Dec 2026 00:34:23 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgAJ9-0000000BriP-3AhH;
	Wed, 23 Dec 2026 00:34:20 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 4A9EC402D9;
	Wed, 23 Dec 2026 00:34:19 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797986059;
	b=J+ji0z4qxXbIOHvx4qJSb4NgWTl2YmwgQa4Ww1ubWBxEm2sS4ZakSQumg2suhniMbVFj
	 3zw0DAhQO3nNdOqABIY8ieOnRCSQMWJSEh1MQHJVdjQ0SPzyI1JmwVUB3ltxYLdGKY/K1
	 kIdIkz3Vc6vg4RvJeqNh7KzBTrn5uydVF79p0qDJW+qXHi2k16tLrfPgqZk8UDCE1Ol2g
	 Tt/qaY4HDa/19rxL0KRRi99b6Qcj4D0K9tsXX7L1OC4XPFyWWFv/joH4LndTeRAtHI/Vm
	 GJ8QGSxVHuVDfX6R4/TGyk0eqogHxAZFDXBCQ6V31oxBmObJfiDfeIh4WKfrMamfwJA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797986059;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=WPI81DnA0a/8J8G3kLgp+bjuAjqwr9l41ZW/Lws41RI=;
	b=BTcaochxWVvWFvpznD2jq1jnJpYZ6cW2/WoP37hPoz8iUXuazV1tLAfKezHoCZWcl0dV
	 P6AYuDRApa+t5IqNSgptBe3cp8mvE0kNtxTQcAwEXlPXh6oESeZum2ND/YZB5MVdwlzAz
	 U+NuXGL7mGe+r514z4ZQAweiDLwKA4zX0J7d3GiVYmJO8yT/slFk7IS7K/Hv0nECh3yzl
	 AYQ+81fztdAjqZxS9NWIHGTgIy95xqMvSCiU3eIyEx3ERM5Gfxh1pWhwYzn/fOMkLGEez
	 BJtMAMRDeo9uaQN9vwK1rf0K1V2F6iPVOSy0etM0RIU2VPHxUf0iOzEB8UAB58B/v6w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 3219A1F000DB;
	Wed, 23 Dec 2026 00:34:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797986059;
	bh=WPI81DnA0a/8J8G3kLgp+bjuAjqwr9l41ZW/Lws41RI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=GsddyhLGszuuhyBcB0B32d8eEgJ798o72A6LB/mgVh8qd398FmG2RR1l3T+VfbkHQ
	 1u7LanoheHhzWBJeBiesHls+dcUAOLN5IVS+M04yQgMu9lcXJ6eY3MQTEKueLhiKXr
	 i99Yz/jt2X5PS0dOrsH+jGBKW4fAGh+sNpzG/2EE11+DoyhW6Eu64js61XYPXzuOSw
	 dXadL3wbl/BYptTHCKXBmN1Rr3M+VVue4iVUnbKg98upTn3ODdly040rDXwuwwk8kz
	 1GP2Vv1JYIR3WhjMHWaFA+sISXj5tJJDi9Bh1XridkbPbymrs6UjZmTNhTsZCIjupK
	 uIgr7eX6rl4sw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B455D56C77;
	Wed, 23 Dec 2026 00:34:16 +0000 (UTC)
From: Gleb Pesin via B4 Relay <devnull+dormancygrace.gmail.com@kernel.org>
Date: Wed, 23 Dec 2026 00:34:10 +0000
Subject: [PATCH net v3 1/8] net: ethernet: mtk_eth_soc: allocate DSA
 metadata before starting DMA
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261223-mtk-eth-resource-fixes-v3-1-1d01af3e6104@gmail.com>
References: <20261223-mtk-eth-resource-fixes-v3-0-1d01af3e6104@gmail.com>
In-Reply-To: <20261223-mtk-eth-resource-fixes-v3-0-1d01af3e6104@gmail.com>
To: Felix Fietkau <nbd@nbd.name>, Lorenzo Bianconi <lorenzo@kernel.org>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Russell King <linux@armlinux.org.uk>, Alexei Starovoitov <ast@kernel.org>, 
 Daniel Borkmann <daniel@iogearbox.net>, 
 Jesper Dangaard Brouer <hawk@kernel.org>, 
 John Fastabend <john.fastabend@gmail.com>, 
 Stanislav Fomichev <sdf@fomichev.me>, Sean Wang <sean.wang@mediatek.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797986055; l=4049;
 i=dormancygrace@gmail.com; s=netdev; h=from:subject:message-id;
 bh=srlQ0sIF9vrCRCe8vaRAfR8hMApBdu0lXAhvdEcuoZE=;
 b=Jg2Uk3RyWF5XGxvNjk5JrOcO9hJFDn7uM+AZIqWQ8LcuUnna/Y4R5BlOJ8HrN1EX3TPCAhDvT
 8eIu4YkWwyJBlkPgRFbX6HpxmOpQy+DNB+GL2rcMEEV+ggVfP3TnT46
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
Cc: Stefan Roese <sr@denx.de>, =?utf-8?q?Ar=C4=B1n=C3=A7_=C3=9CNAL?= <arinc.unal@arinc9.com>, netdev@vger.kernel.org, linux-kernel@vger.kernel.org, Gleb Pesin <dormancygrace@gmail.com>, linux-mediatek@lists.infradead.org, John Crispin <john@phrozen.org>, bpf@vger.kernel.org, Michael Lee <igvtee@gmail.com>, Piotr Kubik <piotr@kubik.pl>, linux-arm-kernel@lists.infradead.org
Sender: "Linux-mediatek" <linux-mediatek-bounces@lists.infradead.org>
X-Spam-Status: No, score=-18.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Gleb Pesin <dormancygrace@gmail.com>

On NETSYS v1 with MediaTek DSA untagging, mtk_open() can fail to
allocate a metadata destination after starting phylink and the TX
queues and taking a reference on the shared DMA engine. A failed
ndo_open does not set IFF_UP. Closing the interface therefore does
not call ndo_stop to release the PHY and the DMA reference.

If the PHY is still attached, a retry can fail with -EBUSY. On a
fixed link, the next open can take a second reference and leave DMA
running after the last close.

Move the allocation ahead of the PHY connection and DMA setup.
Keep the existing per-engine cache so a retry can reuse the entries
allocated before an error. Leave the register writes for interfaces
without hardware untagging in their original place.

The MT7620 DSA RFC included this change. Split it out to fix the
failure on existing NETSYS v1 devices.

I found the failure during code review with OpenAI Codex (GPT-6),
which also assisted with the fix, tests and commit message.

I compiled the driver's open and stop functions in a host harness
with stubbed netdev, phylink and DMA operations. On NETSYS v1 with
MTK DSA untagging and no XDP, fail each of the seven allocations
in turn, retry the open, then close all open MACs. Repeat with a
second MAC already up. Before this change all 14 cases left a DMA
reference. After it all 14 balanced. I did not inject faults on
hardware or run kernel selftests.

Fixes: c6d96df9fa2c ("net: ethernet: mtk_eth_soc: drop generic vlan rx offload, only use DSA untagging")
Link: https://lore.kernel.org/r/20261213-mt7620-dsa-rfc-draft-20261208-v5-3-04f79bebed10@gmail.com
Signed-off-by: Gleb Pesin <dormancygrace@gmail.com>
---
 drivers/net/ethernet/mediatek/mtk_eth_soc.c | 48 +++++++++++++++++++----------
 1 file changed, 31 insertions(+), 17 deletions(-)

diff --git a/drivers/net/ethernet/mediatek/mtk_eth_soc.c b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
index 2acadebb036e..31f056ff75ee 100644
--- a/drivers/net/ethernet/mediatek/mtk_eth_soc.c
+++ b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
@@ -3571,6 +3571,28 @@ static bool mtk_uses_dsa(struct net_device *dev)
 #endif
 }
 
+static int mtk_dsa_metadata_init(struct mtk_eth *eth)
+{
+	int i;
+
+	for (i = 0; i < ARRAY_SIZE(eth->dsa_meta); i++) {
+		struct metadata_dst *md_dst = eth->dsa_meta[i];
+
+		if (md_dst)
+			continue;
+
+		md_dst = metadata_dst_alloc(0, METADATA_HW_PORT_MUX,
+					    GFP_KERNEL);
+		if (!md_dst)
+			return -ENOMEM;
+
+		md_dst->u.port_info.port_id = i;
+		eth->dsa_meta[i] = md_dst;
+	}
+
+	return 0;
+}
+
 static int mtk_device_event(struct notifier_block *n, unsigned long event, void *ptr)
 {
 	struct mtk_mac *mac = container_of(n, struct mtk_mac, device_notifier);
@@ -3629,10 +3651,17 @@ static int mtk_open(struct net_device *dev)
 	struct mtk_mac *mac = netdev_priv(dev);
 	struct mtk_eth *eth = mac->hw;
 	struct mtk_mac *target_mac;
-	int i, err, ppe_num, mtu;
+	int err, ppe_num, mtu;
 
 	ppe_num = eth->soc->ppe_num;
 
+	if (!mtk_is_netsys_v2_or_greater(eth) &&
+	    mtk_uses_dsa(dev) && !eth->prog) {
+		err = mtk_dsa_metadata_init(eth);
+		if (err)
+			return err;
+	}
+
 	err = phylink_of_phy_connect(mac->phylink, mac->of_node, 0);
 	if (err) {
 		netdev_err(dev, "%s: could not attach PHY: %d\n", __func__,
@@ -3695,22 +3724,7 @@ static int mtk_open(struct net_device *dev)
 	if (mtk_is_netsys_v2_or_greater(eth))
 		return 0;
 
-	if (mtk_uses_dsa(dev) && !eth->prog) {
-		for (i = 0; i < ARRAY_SIZE(eth->dsa_meta); i++) {
-			struct metadata_dst *md_dst = eth->dsa_meta[i];
-
-			if (md_dst)
-				continue;
-
-			md_dst = metadata_dst_alloc(0, METADATA_HW_PORT_MUX,
-						    GFP_KERNEL);
-			if (!md_dst)
-				return -ENOMEM;
-
-			md_dst->u.port_info.port_id = i;
-			eth->dsa_meta[i] = md_dst;
-		}
-	} else {
+	if (!mtk_uses_dsa(dev) || eth->prog) {
 		/* Hardware DSA untagging and VLAN RX offloading need to be
 		 * disabled if at least one MAC does not use DSA.
 		 */

-- 
2.53.0



