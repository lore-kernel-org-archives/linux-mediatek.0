Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42DEA606A33E
	for <linux-mediatek@archiver.kernel.org>; Sat,  5 Dec 2026 17:22:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4mFY+7wN;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JoV629Mr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=cf0EggvPvuas3MhDk7ychANpYolebQ16TLXEe7u0cR8=; b=4mFY+7wNJ/QMdz
	kL8XaqLyF+Hgfb8270hJw6c8dJmGXQLkEXp96043ACjfzCM6EcxvK/PqTI1UaddJSJUkeyjl8h2zs
	kQLUgK/v5B8DsoEPbjZmfoGAiR2qZfqRmv5PZFDatK8otpqLWtEYDNfpqmOdwq/Q+RDqre4ZoVhRT
	kLf7JBndallaewASi6pTySC6DuNhWig1jGruPJlfkYufedfb9BMs0Jcs9k2LZG0y57jNxme2cUMap
	wqJnQdH4gyGxb189Fdumiv+0u+tLEesc28+TDB+hc0VOAEJOaP00zeLzYKXqny9L8Ctc3ply03yGX
	AFH/rzd8jHxLEQR9nkDQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZtTA-00000002gtp-3WP7;
	Sat, 05 Dec 2026 17:22:44 +0000
Received: from mail-pg1-x534.google.com ([2607:f8b0:4864:20::534])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZtT5-00000002goa-0Dfk
	for linux-mediatek@lists.infradead.org;
	Sat, 05 Dec 2026 17:22:42 +0000
Received: by mail-pg1-x534.google.com with SMTP id 41be03b00d2f7-cded3aee68bso1120469a12.0
        for <linux-mediatek@lists.infradead.org>; Sat, 05 Dec 2026 09:22:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796491358; x=1797096158; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cf0EggvPvuas3MhDk7ychANpYolebQ16TLXEe7u0cR8=;
        b=JoV629MroVCdyElT7mBpYC8KqvjOq4wfjUKEWKyh8b32gG3C+Vj3MxwwyowFDlKnJ3
         RO1H9FUKj84DtUpYADxSR+ahhhHr8LD9SdrmV7+xjwoUFLYzWaTug/I9D4KYfsAeyeih
         Jy0r9y4F2fWYr3QdswnIYmEgqtdoEBd9xZnmP34HBptPg9rozfa2Ri6XPzcDOJabNloN
         XVFzWsETVYIibErBBvFU+cCOyYiOhUUIyPHZCLaJWVfhpD4tY/vdOh7H7pLBsPYVRsFK
         3VSqWUY3eIbnfhnLc2TvRrJMiOtEJdTwEvPHU3YsEZGIknq61zpMgzQe/EyjdtlukZ3j
         KulQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796491358; x=1797096158;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cf0EggvPvuas3MhDk7ychANpYolebQ16TLXEe7u0cR8=;
        b=M/DBBqo6iWzEUU3DrGtFKzOoqesw+x3DHYoO395XkDzMWvLC5ulumci8txW3mO6IiF
         8PFwbLqKxrBJRNrtaPWmGHfMnHR9lLWxwwgrdBGNyDm+tJCEfytfrIdmvqjBRhm+cHQw
         hqaba9SRi/S+XvSGeX9/hu+XitQ+PoDglgiEbHm9gRoopz1e8er9n5LXkME1NNPLauFq
         wH1FhxZbGct+LBX/aRObz/gwo6YM0PB4D2oaiQyNlX4DkMSb5PvInU2G60kVSlg1Zq8d
         McgFOUbkWGGYMGgW8iTCt4eZm3zr3dPUgab6hzewU959lBfhwRNzG1LpSCnE477TTxA6
         AH2g==
X-Forwarded-Encrypted: i=1; AL+hErH3F3pcCdo6S7o7A5ALL6FDBJM4GktRRGrH2WmrXfHmRR+tgWpWrA76H3nVRSC5uJ5/lF8oKzPCVwXS0WWZUA==@lists.infradead.org
X-Gm-Message-State: AB4q+uEYqswS3aUEMUFH3Gv2CQ+0m24WFum759Blv+t2zusY+Qo7SJRT
	dkceClShZ5wMMWbas1zzUHaW7MqQ9+6xawXeGxRrUWomAKBVmKznzWbY
X-Gm-Gg: AZFdTZdk+6aawHlS3YKMqiHgkA8TVa2l4pDpqTkhZXrwVgHWzNTNQeHYXx7Xj5rhOPV
	SZvrUQw5iiBcJ0kQuFrISiUPhKIv/QoyKlsazB7G//zePiY6cP7ndicR+r8a7qn9cMQVDGMvFWq
	RmHb48vgCdBOy5zLWu3wME9w6aSYSECIyWAP+0BaJ07WUSctmhvUJuiQRBMwvjzFiFLgtfIqKSB
	vMdOHkx+IICvcaMdvm90BITJf7Whrxh1pioIJjqTLAWGNB2NmMCJI53JE4pNjRahK/mOl2FYu9B
	zc1M5AYsbSaIMLf6pBoV2kD/hPOs1D3M7Cke/VDlr5S9w2vr3YrEamlAbTSa6CsrenWv+ubu0oP
	uuxNgs45kFgLZH17nMIQjPnGS/Wkn8jTtiMn9vnKJRRqsw93IfMj8LVQsbUVKFOBLckR2db/nfQ
	upVfyimTCNnYF2LYqoc2bYC3rt1YlhqeXA6eQWBkhG/rbnLMltvU9mBrUYXexZpHXAeq37LrosC
	xB6n6YCs3VYs4xCaFnRtjQKG/RGqLjGlYdkUOenTe33wb6ZwySIkGvnULj77gYTGi1hNQx6YM3k
	2KjUSPG7/In9ULhY4hCJE+id+cvqttAS6pf6S93hRCj4i8J4JJuxgBWZ9dpMi46J/D7Lm2Jt+Yi
	6vYrq8U0SqC14zcBuVEGoB9D7bkEy49ZE5UZGRQCkKOnV
X-Received: by 2002:a17:90b:53ce:b0:3ac:b6eb:e0de with SMTP id 98e67ed59e1d1-3b5e05490a2mr3716826a91.4.1796491358097;
        Sat, 05 Dec 2026 09:22:38 -0800 (PST)
Received: from acemagic-m1.tail4fb79.ts.net ([2401:7400:c804:b668:f48e:f199:3436:a1e6])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c73287eesm14863602a91.0.2026.12.05.09.22.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 09:22:37 -0800 (PST)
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
Subject: [PATCH net-next 04/13] net: ethernet: mtk_eth_soc: complete PDMA TX on the right MAC
Date: Sun,  6 Dec 2026 01:21:43 +0800
Message-ID: <20261205172152.3142989-5-hjf3108@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261205172152.3142989-1-hjf3108@gmail.com>
References: <20261205172152.3142989-1-hjf3108@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261205_092239_101040_49F8ED12 
X-CRM114-Status: GOOD (  10.30  )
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Prepare for RT3883, which has two MACs. mtk_poll_tx_pdma() completes
every skb on MAC 0, which is only right on MT7628, as it has a single
MAC.

Use the MAC id stored in the TX buffer, as the QDMA path does.

Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>
---
 drivers/net/ethernet/mediatek/mtk_eth_soc.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/mediatek/mtk_eth_soc.c b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
index a52f6a57ee..4099d7c426 100644
--- a/drivers/net/ethernet/mediatek/mtk_eth_soc.c
+++ b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
@@ -2541,7 +2541,8 @@ static int mtk_poll_tx_pdma(struct mtk_eth *eth, int budget,
 
 		if (tx_buf->data != (void *)MTK_DMA_DUMMY_DESC) {
 			if (tx_buf->type == MTK_TYPE_SKB)
-				mtk_poll_tx_done(eth, state, 0, tx_buf->data);
+				mtk_poll_tx_done(eth, state, tx_buf->mac_id,
+						 tx_buf->data);
 			budget--;
 		}
 		mtk_tx_unmap(eth, tx_buf, &bq, true);
-- 
2.53.0


