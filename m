Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0289F606A323
	for <linux-mediatek@archiver.kernel.org>; Wed,  2 Dec 2026 01:01:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=t9FyGK97;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=ARlNgVTU;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jQGAULa+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=juAcgo0P2p+XATq8AImJ4/2EmWJGI4YsTUIxozQFTcA=; b=t9FyGK97RwDZ5N
	FjhqscDUpH9fQUPuLyx4HXtyTgyZhYYC+nmzDVQDYDCbpejEg0f//gfaZ8XT0bIsnqatvSoUz7U0+
	/e409NnEgG8CEI6TPJ7KM7IiVBheFTzfYxmSLtHw3eQ92F3R7K64rBhNvENrMDq8cb/kaWQy+iuDI
	dw7HybY7/8L1+/ZzEfHNhsccx6HhROU20s1aIM0jI9HA3V/RtHwHpVUhFQmR19SuFoYDc/eoMmBrz
	1xq52RA13PghAkG5WN1TIphcrQEVSDurx8/s3gXFU5hkiyawXLHMvo22xbOi4Yu4ktlaRq3QeWHrw
	QFnKEjMH19/miY+j/WBQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYYjN-00000009pzA-1Slx;
	Wed, 02 Dec 2026 01:01:57 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYYjK-00000009pxd-2DUb
	for linux-mediatek@bombadil.infradead.org;
	Wed, 02 Dec 2026 01:01:55 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=juAcgo0P2p+XATq8AImJ4/2EmWJGI4YsTUIxozQFTcA=; b=ARlNgVTUBZclGd07g6VYO8DYyK
	OnUVXfqJPQaGOdGlyil71RDcRmmprNcCScR1JyeQWIclfFb4dz0R1dR4ArGrVvHtj5Lv5GjFP2R/I
	UEgO2+iMTiZbcfnHWCvflWnFktnh3q1tGq/Yl6h8poxw2lXdIdZY9proUWFwcn/zHZHEQTh31/ZZD
	3zHI5ZV6vwUODSdtbdAv1A1DYg/qDAKiGNXEhtRxM+KqoxMGnqNd8mGJD8uHS22ixQpxSbqLq5Ezy
	ih59qhTgLSyhhR+xp+kxSL6Ivl/JyYEJmnm1aNCtA9PNifqFW0OU2Q2biDH1NTaBIjxGs+d3HWiVb
	mOy8bw+w==;
Received: from mail-dy1-x132b.google.com ([2607:f8b0:4864:20::132b])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYYj7-0000000BfAj-1WXe
	for linux-mediatek@lists.infradead.org;
	Wed, 02 Dec 2026 01:01:43 +0000
Received: by mail-dy1-x132b.google.com with SMTP id 5a478bee46e88-386ab9ab619so18799035eec.1
        for <linux-mediatek@lists.infradead.org>; Tue, 01 Dec 2026 17:01:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796173299; x=1796778099; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=juAcgo0P2p+XATq8AImJ4/2EmWJGI4YsTUIxozQFTcA=;
        b=jQGAULa+JkxcNlsbwBc1aLogABzOH2bWI5lIdDhJGsfstGUWrGfIOaccYwvQCB9O1u
         p9TMyWdVaVZzQwSOyTiew8bXlor4lyytueLNj7LEfBRvwK2nFB3he61rIBhYvad1T6Bq
         0vz0XqqipT3Ze5sz6uiEVj8gzskb3xwjDni3PeAmJC9aKwurXchbGbWpP3Mf1IDBCEc3
         9K5fk2db+1tLP9e1Iwdx/x006ZQC0EKoa5uQTgBCUIj+sLk+l/GqvmeTP4dnY2aD5XGn
         WdvjL3UwO0k4yzmxiA0JULgcGLfYby8tkAEOXiaKt71GGFO3nWx1Zd5wq883zsU+5MV8
         DP0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796173299; x=1796778099;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=juAcgo0P2p+XATq8AImJ4/2EmWJGI4YsTUIxozQFTcA=;
        b=Zi5m1BZrcm6rL9T3LpaF81PntX7R5EsH/eU8jUTNB/sQ3Fni6ZP0PBjH1KcOaHXAvt
         SCkfVEMgzpisJtUB3efucXcC7j6q/+IWG7NfWmyukHy97CRJgDMTUiBLc1BQ225pSQ5K
         dHpUHLbPDNAW81uG8+ddofDhCqqzEiSd2s0EL5CE5YUkStMZwmTOumXSd5TLZu3NAhsV
         LvBMhzRJcQwD/o5oQ8L98SM2ooqVCTcivVqpd32vFwO1ruNUdkmxCqte6EBP0dkvx/o+
         rCsn8uxmRzgBE3Lj4IXZ4BqQ94WJrKRjZa45OyvnM6zxsVvH53WOExPmV4fuduhH+xW3
         ljUg==
X-Forwarded-Encrypted: i=1; AL+hErEWM/ub/Sn/J+KJ/lnDhghs2OqqWwgW10XMNMgoyEzNpD/bS1WiaknkRTUB3yqIH4H0XvMySVurE3eXInnbTg==@lists.infradead.org
X-Gm-Message-State: APuU4Z9wm0w+uSw5KsXRJPs6q6lGRH6gVuNLLtedk+KrduchAMtIswvY
	Xm9km5R3fyNy29AFHrEUcP7qU9lxNGrqwCZ5Tkrqk2lbN5dgiJdOYM8v
X-Gm-Gg: AZFdTZeiE12Sf5gHnXpt0On6+jL/xqq10LxgvmpxeEcT+P1w7GJ2DcjIPao4NfDMcn/
	y7XR4dtvr1/eevUjnI09w5qCVJEFaH/+gf3Qf/fV4zDBdR+bUWsvWbobZXrH3sF5e+SmvwBXj3Q
	wWzz5r9xQ0WNHEMUzCHJXfPjRcloiwQVdrszuxaKVTjkY7SDp2D29pZao5BbgjniOQkLwh8dhwe
	r/CBpTwnAKEw7/yU9o6WV/SKayGm44EjVbBavwi99/BLQ0UQUs+fhPouv1swXqXhS4V4lSJ+Y/O
	mbH6PboRGhillA9LMhf3iVBECe+y5Oojh3kxqEhCGLwYSEtx6QiLqhI9rYuT5xMTSrEzgYP3R/+
	3OGRsE10qlTFpFPQHvpHvD4+9aZZ/QOU4JEYJUBNSyfoo46F6TGQMvDHi9QdB+mr30w3hoA3+Pn
	3MSfsDtyaRrubnud4K4IKQBv942plNiM8zTv7klQshMP0cYh7jsGJdXmvuojKwE5+svCdbv4ee5
	R0sqkcNYEFwC1uWqiKx0FKaXD2baGOQxteI7Wz1fJ8Xw5K+UF6qR8VeT1twl+pi5ilu8/3kVXN2
	IqRf5a+4wHfIoD4b2LQp4FSu7b+gyWbeeUxP2ddxvFsrIplLeDCoqQ==
X-Received: by 2002:a05:7300:c011:20b0:386:b100:467f with SMTP id 5a478bee46e88-386b1004ac7mr32610045eec.11.1796173298858;
        Tue, 01 Dec 2026 17:01:38 -0800 (PST)
Received: from csl-conti-dell7858.ntu.edu.sg ([155.69.195.57])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd40c5sm138917113eec.10.2026.12.01.17.01.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 17:01:38 -0800 (PST)
From: Maoyi Xie <maoyixie.tju@gmail.com>
To: Felix Fietkau <nbd@nbd.name>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Ryder Lee <ryder.lee@mediatek.com>
Cc: Shayne Chen <shayne.chen@mediatek.com>,
	Sean Wang <sean.wang@mediatek.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	linux-wireless@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Subject: [PATCH mt76 1/3] wifi: mt76: mt7603: fix out-of-bounds read in mt7603_mac_add_txs
Date: Wed,  2 Dec 2026 09:01:28 +0800
Message-Id: <20261202010130.442099-2-maoyixie.tju@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261202010130.442099-1-maoyixie.tju@gmail.com>
References: <20261202010130.442099-1-maoyixie.tju@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_010142_415394_87D3083E 
X-CRM114-Status: GOOD (  12.76  )
X-Spam-Score: -0.2 (/)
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

mt7603_queue_rx_skb() walks the TXS entries up to skb->len. A frame of
several DMA buffers is not linear, so skb->data only covers
skb_headlen(skb) bytes, and the loop reads past the head buffer of the
skb.

Bound the walk by skb_headlen(skb). For a linear skb both lengths are
equal.

Found with a CodeQL-based static analysis tool. Reproduced in a
userspace harness under AddressSanitizer. Not tested on hardware.

Fixes: c8846e101502 ("mt76: add driver for MT7603E and MT7628/7688")
Cc: stable@vger.kernel.org
Signed-off-by: Maoyi Xie <maoyixie.tju@gmail.com>
---
I used an LLM to help write the harness and this patch.

 drivers/net/wireless/mediatek/mt76/mt7603/dma.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt7603/dma.c b/drivers/net/wireless/mediatek/mt76/mt7603/dma.c
index 491c8c937031..b7cddd3e56d8 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7603/dma.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7603/dma.c
@@ -113,7 +113,7 @@ void mt7603_queue_rx_skb(struct mt76_dev *mdev, enum mt76_rxq_id q,
 {
 	struct mt7603_dev *dev = container_of(mdev, struct mt7603_dev, mt76);
 	__le32 *rxd = (__le32 *)skb->data;
-	__le32 *end = (__le32 *)&skb->data[skb->len];
+	__le32 *end = (__le32 *)&skb->data[skb_headlen(skb)];
 	enum rx_pkt_type type;
 
 	type = le32_get_bits(rxd[0], MT_RXD0_PKT_TYPE);
-- 
2.34.1


