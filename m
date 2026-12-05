Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8EA7606A31F
	for <linux-mediatek@archiver.kernel.org>; Sat,  5 Dec 2026 17:22:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jIcdoxQS;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z05RmYnP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=nzL1bR4mvr1PX/KH4uQDg+/LklnlZh40Fvc0cW8Lhlo=; b=jIcdoxQSzIFUtE
	+vJGNafZZPTHLvVSzL16OzWk/KmnbTFpDuxixxChCqUfBcioaw7/pZ2f+bxgRvWgwhUwX47g8W29V
	LFl7g2JRapp0slrsuKdAqF1ApTtXqDZ7UQEv9GsliWabsAbhT+P1dQJrRssBoO+Nid8ByOCAH1p/J
	Tx8UFds5dFbOxkA4NE+LD7dRyBgnTtCRs8vjIlhhtjhFtUilHAONpdVDyGHF8CmlmcWklKO9lVKDw
	zHVyNL2iFfYEIWQrUB8aXKBIsWqMZ9MFfn++bCAVJmvMtTCyf6wIfXFOW4wlkTdWJ6Xc/X+aYReB5
	KAqILcqkytAHMQkVrAtA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZtSs-00000002geI-14d9;
	Sat, 05 Dec 2026 17:22:26 +0000
Received: from mail-pj1-x102a.google.com ([2607:f8b0:4864:20::102a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZtSo-00000002gcG-3d2L
	for linux-mediatek@lists.infradead.org;
	Sat, 05 Dec 2026 17:22:24 +0000
Received: by mail-pj1-x102a.google.com with SMTP id 98e67ed59e1d1-3b413d04c93so1294956a91.1
        for <linux-mediatek@lists.infradead.org>; Sat, 05 Dec 2026 09:22:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796491342; x=1797096142; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nzL1bR4mvr1PX/KH4uQDg+/LklnlZh40Fvc0cW8Lhlo=;
        b=z05RmYnPA4Y6sE+aBBnQt3yIFMfeZ5FN463adCKXsSSkH5QFr5ACvqTJrdkLj7EBWN
         R3S0XRgzL4lw0M3G8o25Ow+uirFOn5GlkJD8hIFfa5XY2gEiSPxqWJJ4mK9amJsUCP/J
         hIkiQH/MIT7djLFx8DXNP/xpKAAH6utjkQGmI0jSfyslAD3Se6B0/z8CVL6ArTSgw7nP
         hIPuj/40wTGe8fgd6i57PTZ73LzC/akPljMa99OFhDSiBeA/xkWPDyfC1ig69tgqvJOG
         gDpTGL3rCDIBd8wJ+dSVPQPoamxtV1JyFwny/ynflmT20ZoqZSO1b8fXZFwwtRiJ0AbH
         Y/pw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796491342; x=1797096142;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nzL1bR4mvr1PX/KH4uQDg+/LklnlZh40Fvc0cW8Lhlo=;
        b=pI4H1yG/CvjTg4//ZGveEr1ohfhFv3VGj5YP/Um/rX6QD7jV8MChab4sNlwTQXxUHk
         2/2lXDzcO824NFL8sj/VhjjufOedWTBWDAtfIHPlqn6IvukNJW5qsCOuRqdzkMK5A65n
         msSlaC0Io+hbfFgPphZ/+PSnaIn7rpj3+u7GaYyj5JgA87GC64TURbbVzqhVxhKlsong
         E9b7TVzMcT+8XheLsMJyfeWBfXoAY3qVm0aroeMNQwXxi1j1YEfC+xSra9qEdgCRxh6f
         U+toyLq46ekRjWG7jmkNUGRxmijo6GyK1c6JesXkMqWma4bgMAePBqb3Av4+P1oanQxe
         j7Rg==
X-Forwarded-Encrypted: i=1; AL+hErFRPLN7I66kshFydCgEiS2rKKMOO2Agr4SSdnagMV0pGwXZJn9z99nylrtUIEZaiu9CeljyDQ8loGwY1UqQ1g==@lists.infradead.org
X-Gm-Message-State: AB4q+uG+gRJSQflDvRzg9Ep8BKNHXxRxtN9LhtDP1r49G2Pci+EcYA1P
	N2qP2dn27rr2W1psPLNHLzoZZtb10CIZ7Iv6/8k3Nlp22T0PkO0KY4Z2
X-Gm-Gg: AZFdTZezs5iHb3/0sOd4FJd3Y+9Gc8b/wkhdka70iFdFCJqWbRngrbCuOlTZvZfZYvl
	NPkeFKnVWD+p77eQTs+4dHprMgBPFQNAfn+rBODGrJVkrspfmVdAXXXWEcCgapEZeP+SCzKlkmf
	WjrXJ2+9GPAmPMGTOflpR3mQzZFUy+028c2D5vplGQ3fBBF/vFng4rA20rA5kt4S+NTqRDvFeIX
	oJJAR9t53FP1yOmmQnkQDvOqPINXeI/tE+r9uGh4dXll892ypWPsykXWANEtXzRS9fltUd3LqsU
	0a8FkbGn2rF+hunNm7+VSWDA68sORtxE88EKmH7q+SCpRbMdmemni4P3nKznpyne1GXetIdJLEo
	wf4H26x+yFiOxRbpDzP9WS+Zbl7n+cD3eH7ce3XKrTrtHWnY2DqUBvAf8T4RZ4j4ZY+u6k1dV5Z
	6wZjOrWMT7bC7HXlSuXa6VZ6dU5mAt8kcD/yjwQVDpUWattZba4K5OmrSFlPh4r5UfydPsIsMie
	SnaE2W0eTdSZ15exc5P8PdygydEt940Vc849SjxaKMAgbmFJMuEFrk3DU9noRYv2OGc5YhM4wuz
	mEI1A13ctiz0xjF/+3Zbitx6Xf4p8PzBXFtGVZc74bCzp0q3EwsFenx2Z7upky+0qjld0S+UyDX
	1UgzxsZfAn035dG/ld4mMEcVK9M86iosXFbBSNdrvd4cz
X-Received: by 2002:a17:90b:1809:b0:3b0:9317:5842 with SMTP id 98e67ed59e1d1-3b5e06978aemr5711420a91.48.1796491341794;
        Sat, 05 Dec 2026 09:22:21 -0800 (PST)
Received: from acemagic-m1.tail4fb79.ts.net ([2401:7400:c804:b668:f48e:f199:3436:a1e6])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c73287eesm14863602a91.0.2026.12.05.09.22.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 09:22:21 -0800 (PST)
From: Ho Jie Feng <hjf3108@gmail.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Felix Fietkau <nbd@nbd.name>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Russell King <linux@armlinux.org.uk>
Cc: netdev@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	Gleb Pesin <dormancygrace@gmail.com>,
	Ho Jie Feng <hjf3108@gmail.com>
Subject: [PATCH net-next 01/13] net: ethernet: mtk_eth_soc: reset PDMA TX completion index on ring setup
Date: Sun,  6 Dec 2026 01:21:40 +0800
Message-ID: <20261205172152.3142989-2-hjf3108@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261205172152.3142989-1-hjf3108@gmail.com>
References: <20261205172152.3142989-1-hjf3108@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261205_092222_929858_EDCB8430 
X-CRM114-Status: GOOD (  10.00  )
X-Spam-Score: -1.9 (-)
X-BeenThere: linux-mediatek@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-mediatek.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-mediatek/>
List-Post: <mailto:linux-mediatek@lists.infradead.org>
List-Help: <mailto:linux-mediatek-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-mediatek>,
 <mailto:linux-mediatek-request@lists.infradead.org?subject=subscribe>
Sender: "Linux-mediatek" <linux-mediatek-bounces@lists.infradead.org>
X-Spam-Status: No, score=-21.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

mtk_poll_tx_pdma() resumes from ring->cpu_idx, and that field is only
ever written by the poll function itself. mtk_tx_alloc() resets the
hardware CPU and DMA indices of a new PDMA ring, but leaves the software
cursor at the value it had when the previous ring was torn down.

Start the software cursor at descriptor zero together with the hardware
indices.

Fixes: 296c9120752b ("net: ethernet: mediatek: Add MT7628/88 SoC support")
Link: https://github.com/dormancygrace/net-next/commit/c865cc487e7008aabd7a6616be5515b7541a657d
Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>
---
 drivers/net/ethernet/mediatek/mtk_eth_soc.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/net/ethernet/mediatek/mtk_eth_soc.c b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
index 21abeccfe0..e4b703a79d 100644
--- a/drivers/net/ethernet/mediatek/mtk_eth_soc.c
+++ b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
@@ -2749,6 +2749,7 @@ static int mtk_tx_alloc(struct mtk_eth *eth)
 		if (mtk_is_netsys_v2_or_greater(eth))
 			mtk_w32(eth, val, soc->reg_map->qdma.tx_sch_rate + 4);
 	} else {
+		ring->cpu_idx = 0;
 		mtk_w32(eth, ring->phys_pdma, MT7628_TX_BASE_PTR0);
 		mtk_w32(eth, ring_size, MT7628_TX_MAX_CNT0);
 		mtk_w32(eth, 0, MT7628_TX_CTX_IDX0);
-- 
2.53.0


