Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6484607EE1C
	for <linux-mediatek@archiver.kernel.org>; Sun, 13 Dec 2026 08:35:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZX/4yovg;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UhKozQHd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=t2OU44UCvk4jx32lbJ2l6vsV7I5TD9ZpBIKikp0fOus=; b=ZX/4yovgYiCcA8S87AUXhlt9fk
	mEPLeOXl5GpgSSFterJRT4Boc9CIU0TtS5ufpGEnDS0xNJnzKn/oejPwysdZYVwA96dDr1hJcUZo7
	FGOJTmtN9K0iEUsn9EEMJ7PyZOo1ksgAbwiSA5O+G/BQysPL4HUaQKNVZrDZ3gPr+/otgqlEgbOOy
	T6+SYg0p9FZW2D+FVN0/gZqDnOvexDIcTESAInd8ij1E3m6L62gDFYULIZC04hYcrovQ4/VRZ8K/U
	Cg6/5i0aVjyKW9a8Mqfuwygt+QVWATLtetrmkIgNrUJpi7q9c5WCCh89mDCsv5NNCv/ObeVplYW4m
	9DNE4y+Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcf2s-00000004CNA-0vF6;
	Sun, 13 Dec 2026 08:35:02 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcf1g-00000004AXM-0eu2;
	Sun, 13 Dec 2026 08:33:48 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 80884613FA;
	Sun, 13 Dec 2026 08:33:47 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797150827;
	b=KYB4QOboxwJCUGE4PLdEoBIqHDTd5/jDXgrko4vUtG9BkRMtw0E9s2zE7lnSCrYpDHWj
	 xDbTY7mLEgsmvQSr21laosJpFyFEZGIDtIkcWj0zKB5a4N97A/tElykVjHAGoXG4NUAN9
	 2KvbOX9vbcM1BEUdstNjpsXR36KLabue4dLra8Hh9X/KifQaJKKl9IVb5Vfe+P0pRxVeT
	 3xunTj5seb1ycLLdQ5BMivUdF1aAI6i93cryB9WAo4rv3r+bGMi6qb2qfB6rOtDmNXue/
	 7d0xB36px67R/N+IEo+Z0W2mkA8T426N1LWgHHVdqqm3phJZPGQ8Zoef8iaeVOaRVdg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797150827;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=t2OU44UCvk4jx32lbJ2l6vsV7I5TD9ZpBIKikp0fOus=;
	b=0eNdEIlJXCdq+Fm08c7m4L+lGau8mOQflJ5+PAvFr5DBjPAQOWkqZTg//EaBBj7EaB4r
	 afY/SFVwz+aHGcGfjbBKDvSZXQu4kIlCJYk+lrumsGoqpXFookzqg/1GcRzR0cOkL9MQI
	 qCmchwnU2XSsT1zgoc/NuhUBzMCnB/1LIJ5xyOFm9f/ZZ8E3RBirL2RH+jo0e32wKIwEL
	 lFapUTXnilRxbk8ESAIxIkSze55L2HCAjHTC7Wu0yT9i5jFDle/5Bk1pf+61WeM6Dfl+M
	 5YuIDzwmvjmQE3XePbhWFccsO4dbOUvVb+x4ekYdUgJ9fk03v/YLHKUnbEbHdXqNcFg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B0E2A1F0180D;
	Sun, 13 Dec 2026 08:33:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797150827;
	bh=t2OU44UCvk4jx32lbJ2l6vsV7I5TD9ZpBIKikp0fOus=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=UhKozQHd3D8Dw4/+BQ+Gs2ubKH0ElbkQQ+rzhK7IIPmj28NfMaGfqLnUWO9BYBvdc
	 B4TNpVoG1hH6/aH7Giwz92vWaidLcdoVFp9iUtRMW7xsjkG7CJLMTHi8ajNnWiei5l
	 A7hbTV8MZ5WGn0Nkc0aZr3IYNIAYaXeKO5kKkf586RkcnOtPkawFMamLW70R1dN/lf
	 hjA+vXuq+461ofADlcUNVcSVURxqcE43RJoLxjXBFzT7C9yLHNufOVMlO15CmVIM6H
	 XCrgXz+T62bUFklSam8knny4qelynxVkooqp70unNp5F4tqPQBCdA4mzK6b/Cg9f3e
	 iYVVb3hnhAjOQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3E782532E9;
	Sun, 13 Dec 2026 08:33:45 +0000 (UTC)
From: Venkat Yadlapati via B4 Relay <devnull+venkat.yadlapati.yahoo.com@kernel.org>
Date: Sun, 13 Dec 2026 14:03:46 +0530
Subject: [PATCH 4/6] pmdomain: mediatek: Allow optional bus protection
 blocks
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261213-aries-pmdomain-v1-4-325880e0685d@yahoo.com>
References: <20261213-aries-pmdomain-v1-0-325880e0685d@yahoo.com>
In-Reply-To: <20261213-aries-pmdomain-v1-0-325880e0685d@yahoo.com>
To: Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Ulf Hansson <ulfh@kernel.org>
Cc: mfd@lists.linux.dev, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-mediatek@lists.infradead.org, linux-pm@vger.kernel.org, 
 phone-devel@vger.kernel.org, Venkat Yadlapati <venkat.yadlapati@yahoo.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797150822; l=4024;
 i=venkat.yadlapati@yahoo.com; s=20261023; h=from:subject:message-id;
 bh=cJQpehd2GAUO1H6dACwhmxlPjGbcbbrhKolKjpbRhBQ=;
 b=NBqpzarkBBsU5qyiZ5FJcBbX6sQ6fvQKnbgudh87SLd35Yp08TKr6mtTG1iSsOh8G1fjT/uBz
 UsS4hePIpXMC8Ho3B1KLJbe5NFLN4V7s03suvIs3ggKf+SNBpaKvt5D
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

On MT6983 the bus protection registers of the VCP domain are in VLPCFG,
which is taken through the mediatek,vlpcfg phandle rather than
access-controllers (see the binding).

Let the SoC data declare a number of trailing bus protection blocks as
optional in access-controllers, fill a missing VLP block from the
mediatek,vlpcfg phandle, and check at domain creation that every block
a domain uses was found, instead of failing at its first power on.

Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
---
 drivers/pmdomain/mediatek/mtk-pm-domains.c | 38 +++++++++++++++++++++++-------
 drivers/pmdomain/mediatek/mtk-pm-domains.h |  1 +
 2 files changed, 31 insertions(+), 8 deletions(-)

diff --git a/drivers/pmdomain/mediatek/mtk-pm-domains.c b/drivers/pmdomain/mediatek/mtk-pm-domains.c
index ae2119949e1d..663490a58b4d 100644
--- a/drivers/pmdomain/mediatek/mtk-pm-domains.c
+++ b/drivers/pmdomain/mediatek/mtk-pm-domains.c
@@ -926,6 +926,20 @@ generic_pm_domain *scpsys_add_one_domain(struct scpsys *scpsys, struct device_no
 	pd->hwv_data = hwv_domain_data;
 	pd->scpsys = scpsys;
 
+	if (domain_data && scpsys->soc_data->num_optional_bus_prot_blocks) {
+		for (i = 0; i < SPM_MAX_BUS_PROT_DATA; i++) {
+			const struct scpsys_bus_prot_data *bpd = &domain_data->bp_cfg[i];
+
+			if (!bpd->bus_prot_set_clr_mask)
+				break;
+			if (!scpsys_bus_protect_get_regmap(pd, bpd) ||
+			    !scpsys_bus_protect_get_sta_regmap(pd, bpd))
+				return dev_err_ptr_probe(scpsys->dev, -EINVAL,
+							 "%pOF: missing bus protection controller\n",
+							 node);
+		}
+	}
+
 	if (MTK_SCPD_CAPS(pd, MTK_SCPD_DOMAIN_SUPPLY)) {
 		pd->supply = devm_of_regulator_get_optional(scpsys->dev, node, "domain");
 		if (IS_ERR(pd->supply))
@@ -1269,32 +1283,40 @@ static int scpsys_get_bus_protection(struct device *dev, struct scpsys *scpsys)
 	int i, num_handles;
 
 	num_handles = of_count_phandle_with_args(np, "access-controllers", NULL);
-	if (num_handles < 0 || num_handles != soc->num_bus_prot_blocks)
+	if (num_handles < 0 ||
+	    num_handles < soc->num_bus_prot_blocks - soc->num_optional_bus_prot_blocks ||
+	    num_handles > soc->num_bus_prot_blocks)
 		return dev_err_probe(dev, -EINVAL,
 				     "Cannot get access controllers: expected %u, got %d\n",
 				     soc->num_bus_prot_blocks, num_handles);
 
-	scpsys->bus_prot = devm_kmalloc_objs(dev, *scpsys->bus_prot,
+	scpsys->bus_prot = devm_kzalloc_objs(dev, *scpsys->bus_prot,
 					     soc->num_bus_prot_blocks);
 	if (!scpsys->bus_prot)
 		return -ENOMEM;
 
 	for (i = 0; i < soc->num_bus_prot_blocks; i++) {
-		enum scpsys_bus_prot_block bp_type;
+		enum scpsys_bus_prot_block bp_type = soc->bus_prot_blocks[i];
 		struct device_node *node;
 
-		node = of_parse_phandle(np, "access-controllers", i);
-		if (!node)
-			return -EINVAL;
-
 		/*
 		 * Index the bus protection regmaps so that we don't have to
 		 * find the right one by type with a loop at every execution
 		 * of power sequence(s).
 		 */
-		bp_type = soc->bus_prot_blocks[i];
 		scpsys->bus_prot_index[bp_type] = i;
+		if (i < num_handles)
+			node = of_parse_phandle(np, "access-controllers", i);
+		else if (bp_type == BUS_PROT_BLOCK_VLP)
+			node = of_parse_phandle(np, "mediatek,vlpcfg", 0);
+		else
+			continue;
 
+		if (!node) {
+			if (i < num_handles)
+				return -EINVAL;
+			continue;
+		}
 		scpsys->bus_prot[i] = device_node_to_regmap(node);
 		of_node_put(node);
 		if (IS_ERR_OR_NULL(scpsys->bus_prot[i]))
diff --git a/drivers/pmdomain/mediatek/mtk-pm-domains.h b/drivers/pmdomain/mediatek/mtk-pm-domains.h
index a6ea5b343bf7..1abc49a9bab5 100644
--- a/drivers/pmdomain/mediatek/mtk-pm-domains.h
+++ b/drivers/pmdomain/mediatek/mtk-pm-domains.h
@@ -219,6 +219,7 @@ struct scpsys_soc_data {
 	int num_hwv_domains;
 	enum scpsys_bus_prot_block *bus_prot_blocks;
 	int num_bus_prot_blocks;
+	int num_optional_bus_prot_blocks;
 	enum scpsys_mtcmos_type type;
 };
 

-- 
2.56.1



