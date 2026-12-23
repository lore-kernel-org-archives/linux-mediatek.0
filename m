Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80360606A31A
	for <linux-mediatek@archiver.kernel.org>; Wed, 23 Dec 2026 08:52:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ShGJvYkU;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=juijhB8X
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=DpGUDLhxYW3G03JU5nJzLGpLqkxtcRM/hdUOllNDNkQ=; b=ShGJvYkU4vEorZACibkSSlTh9O
	e1NUfkTZ6CWy4u3iLIL9XthLfFzjCvvWBk1+BVyJ+1yTl5twDSvoHHrma4aNzxO1xXV6dvpifi41p
	YXs+HiLkDfDRUcSrHF2JrLi/0gCCOdG3gQilyTOmOT7Im/yHrs/62Ir6ktjWIzzahkoQicBTSyH+b
	jjUAiW4fOPlV9XCORBGTAcUiZcobgRtTq/09B7Sl4pZedGdYy5re+/Sd/jGqC17po+EhrHOANQpMV
	E1RY7iOvcAKOwtQgn3r/x0XcBGFxINfsH4zPF6rZAhk+h9WWxKvdAR1Y/TK8vqZDqNpwMhph4Fj8E
	4Q3V8i9A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgI4x-0000000CqCr-10ED;
	Wed, 23 Dec 2026 08:52:11 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgI4k-0000000Cq4r-0oLb;
	Wed, 23 Dec 2026 08:51:58 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 906DE61D5F;
	Wed, 23 Dec 2026 08:51:57 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798015917;
	b=ncQvYHNOCnlSUJDpkvGFWbfBnH0xfz3hV6xiSGSjc8D0Gv3//nT3oMTVZObEFfwvPzBg
	 /PXR9Dt+fevPm/7Nz0vG2TaKkxw0QkDR0HZDMKH7RVGqW3yK2HSQbHpW7qQsXLBhrWVdp
	 4W76qBXtIMCEhfcEXUsUJIk4eKK/Lsp8EwWFJI+ebeGqTKvdHxiyOsx27YOSHmgpOM27N
	 J8QBWS7pdKH7RPErBhDAZWfvuBaVSM0/+w/Nhnu+39VHAUgXjrDu0DF04V/0+g3KS3Bq0
	 hfpmoxvQFpKqKEgeuj95fdiTkEsT6Roi6LZPVfFnjFLlytc2YblEM+uDtOI3WckajPg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798015917;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=DpGUDLhxYW3G03JU5nJzLGpLqkxtcRM/hdUOllNDNkQ=;
	b=QvE6tDRyqdzDsjPaolLckTg/scBGUC13m+LVv2m11in55DObTyyppjamgCVzFuwmI6as
	 J9sqc7QKNSYrujPAWLVDKf+wiuonbbCFYAaQQhcFkGt/W9JVdhLuE5CFRepZjk+Raixnw
	 GGdRYrcxSE1j8xtLnQ4aueATsHnZA0xQwQW/zEt+XTYGTN+pDGrZTGRnHBoaB+Ui0+9bw
	 6Bjtrb2369qPKp9WaC+OUnWEGgdqDTBt+Iahqb1Stq65yKSZFNkugiaFZIwX0xOlBOQ9z
	 qPyG3f4ImoFl34zyEouUtGVd4UK2H7tD00bosgv0/Gur28cNcD8dDI723uspRf4mZig==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 799301F000DC;
	Wed, 23 Dec 2026 08:51:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798015917;
	bh=DpGUDLhxYW3G03JU5nJzLGpLqkxtcRM/hdUOllNDNkQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=juijhB8X2dWUokbzTgxSSonobYWQ/glRTSRBzOQy2u+bQKD1pk5C+CO73FkVh27vu
	 EW1YZxwar2qu4z9BmJh4xtdqEvsikj4Q4I5NT+BPGk+pnd5DijfdMSCsTui/IjKQB3
	 eg972V0a9j9402LxY+Xs+W4WU3WO+m6IWqHbC+6ORqzlwvFckHiTtdJM2V5lcwBnFh
	 bDg0YE0BI8+u1e+ujcjUIHuH7B8XLvMSYG6MpylGOE0LVwgiX8HPmEhU/Taknw58xj
	 +dpiRcBszbxHHnAw9uVEyBaocUt4CXyBRo37udgnfKMpOZV95It9ykgKuCyAHkOWQV
	 RyfYWKpArhksw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 0492756EAE;
	Wed, 23 Dec 2026 08:51:56 +0000 (UTC)
From: Gleb Pesin via B4 Relay <devnull+dormancygrace.gmail.com@kernel.org>
Date: Wed, 23 Dec 2026 08:51:51 +0000
Subject: [PATCH net 2/3] net: ethernet: mtk_eth_soc: manage the flow cookie
 table once per device
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261223-mtk-ppe-fixes-v1-2-a77496249fd8@gmail.com>
References: <20261223-mtk-ppe-fixes-v1-0-a77496249fd8@gmail.com>
In-Reply-To: <20261223-mtk-ppe-fixes-v1-0-a77496249fd8@gmail.com>
To: Felix Fietkau <nbd@nbd.name>, Lorenzo Bianconi <lorenzo@kernel.org>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Pablo Neira Ayuso <pablo@netfilter.org>, Elad Yifee <eladwf@gmail.com>
Cc: netdev@vger.kernel.org, linux-mediatek@lists.infradead.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 Gleb Pesin <dormancygrace@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798015914; l=1798;
 i=dormancygrace@gmail.com; s=netdev; h=from:subject:message-id;
 bh=t54tpsERbJkG7bKBk7K9fOfArH6kA/ZH8TFBzyEKcgs=;
 b=9+S6WLB7yLOMudTA2svkmZt1Zt6mra6BvHxKFMD0+OtB/vxO0BEpjLQ7u3RncpWoGyBGfucT8
 TamVrXfKXSFArkKdAUu/sg/rFFslgfWKuVZcBwGpb1b4niZax9yalGN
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
X-Spam-Status: No, score=-20.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Gleb Pesin <dormancygrace@gmail.com>

The probe loop initializes one PPE at a time but the flow cookie
table belongs to the Ethernet device. Reinitializing it for the
next PPE loses the previous allocation. There is also no matching
destruction on remove or after later probe failures.

Initialize the table for the first PPE only and register a managed
cleanup action before probe can publish the net devices.

OpenAI Codex (GPT-6) assisted with the change and testing.

Fixes: 502e84e2382d ("net: ethernet: mtk_eth_soc: add flow offloading support")
Fixes: dee4dd10c79a ("net: ethernet: mtk_eth_soc: ppe: add support for multiple PPEs")
Signed-off-by: Gleb Pesin <dormancygrace@gmail.com>
---
 drivers/net/ethernet/mediatek/mtk_ppe_offload.c | 18 ++++++++++++++++--
 1 file changed, 16 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/mediatek/mtk_ppe_offload.c b/drivers/net/ethernet/mediatek/mtk_ppe_offload.c
index 8ca694bb5e1b..c9897443d291 100644
--- a/drivers/net/ethernet/mediatek/mtk_ppe_offload.c
+++ b/drivers/net/ethernet/mediatek/mtk_ppe_offload.c
@@ -688,9 +688,23 @@ int mtk_eth_setup_tc(struct net_device *dev, enum tc_setup_type type,
 	}
 }
 
+static void mtk_eth_offload_destroy(void *data)
+{
+	rhashtable_destroy(data);
+}
+
 int mtk_eth_offload_init(struct mtk_eth *eth, u8 id)
 {
-	if (!eth->ppe[id] || !eth->ppe[id]->foe_table)
+	int err;
+
+	/* The flow cookie table is shared by all PPEs on this device. */
+	if (id || !eth->ppe[id] || !eth->ppe[id]->foe_table)
 		return 0;
-	return rhashtable_init(&eth->flow_table, &mtk_flow_ht_params);
+
+	err = rhashtable_init(&eth->flow_table, &mtk_flow_ht_params);
+	if (err)
+		return err;
+
+	return devm_add_action_or_reset(eth->dev, mtk_eth_offload_destroy,
+					&eth->flow_table);
 }

-- 
2.53.0



