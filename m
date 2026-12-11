Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12955606A31D
	for <linux-mediatek@archiver.kernel.org>; Fri, 11 Dec 2026 01:49:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2rM9hMnL;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XM139NDu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=ZFWQzUFaegbDC9DXH6IcOjJ7YLvFiXcoLixKl7bOnKU=; b=2rM9hMnL/8lLRr82qsB/mUVMWu
	s0qcamB9pIBp0GeJFpe30SUm743HtiUHSuwvu3jRlm2XYsAkyl2ewbwaP1GEzqdG9FZwiS9phg1X+
	cq/xA80o6Qhk4OW6JKupj8lSPpTBqRzFPwsVWlm8zK7ELIb/+DkTUqdytZ+koQs4q6YgWwWeGr9z9
	Of10psbqKt5ZMk6JT2rdoFIOXOhtzHyJOc5IphmRgqFZkxJJZLNWsm4gn1Ck3Rxi50qQw3HG82MCK
	Cdr9Oo1tT/XSzjqQzfczS93XG1lMS8kKi68a6mBPUhijWu1mxEz+Nyiuri/Xm38F4BjT/CpMnulpF
	b2yaAJTg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbplU-0000000H2iZ-3FYd;
	Fri, 11 Dec 2026 01:49:40 +0000
Received: from mail-dy1-x132f.google.com ([2607:f8b0:4864:20::132f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbplS-0000000H2gw-285j
	for linux-mediatek@lists.infradead.org;
	Fri, 11 Dec 2026 01:49:39 +0000
Received: by mail-dy1-x132f.google.com with SMTP id 5a478bee46e88-33fb4680717so791111eec.1
        for <linux-mediatek@lists.infradead.org>; Thu, 10 Dec 2026 17:49:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796953777; x=1797558577; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZFWQzUFaegbDC9DXH6IcOjJ7YLvFiXcoLixKl7bOnKU=;
        b=XM139NDu1FlzFbD+lrscO6xO1OZQncKbPYj7KkpSU1KLEBaaeGYQ6n0wtDAhWKjh9z
         V5DTrkvhBRvfdRNACNiqEGQi5Oanl6DUYtWJxgCOT4oORNXMmEkzI0hx36RZS4nUzuw9
         TBKPDyMYb2bWgcZHWz4BH16NEGnFSdYaeYHozp9E5SD9yOQVr/Ay6q9SDIxd+A4bodyx
         UdQxKpepzEFQMysguzjNAJyieFuWu+WqU+2XU4zqmZo87ILtbNRFcWVOxk4+R057m7n+
         9EqaXJZi18une5CxU+6PakTSkAmrbj9lvh1yYEBy+fvFqaVpQ3G+ZULC9zoYowh2WXSX
         qiJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796953777; x=1797558577;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZFWQzUFaegbDC9DXH6IcOjJ7YLvFiXcoLixKl7bOnKU=;
        b=QhEotC7eIrH4SZsi8uafoB2c0ji6cOBkfCI801S9mmVt0uBtZh0DV1DCu0Oo1LQWmS
         HeFeefDmywjayEyuZkjf5t7pRg1+I0KgzPaxl6XbiQ4urwigFSJi7tT10XEC0dCA0qZl
         cqzqspwKknPJIOi1BamvFIR+mzSfhgjraS/tBKtVO9Iyx9L7s5aQ2o//vkuJUfzUpt69
         uGcDFTfW0Swh0OeQLdFCZ1KrrTvu4yjfh0b4+xghAKXFUVCRVnq+R8W+iDsSat+AUXdW
         n39YT2EnrzdvWfbje9Vzo/YeSfk79vI/SGsShkfni6YY4ndx8MKXOHbL174gxRMjnzqB
         PzYA==
X-Forwarded-Encrypted: i=1; AL+hErHluUw3GyGX/Nu4Zqsg+59KoylK4mBJnTp2TyEM38BPuwZ75hj07+J4HY83WA4MSkY0njz0M2oIIPQv7n9LkA==@lists.infradead.org
X-Gm-Message-State: AB4q+uGe2X93T7T72V+meyUol1MQEkusX3IywEA+L5TPbLWjMAgJ38QP
	o5FjNEGGVmoX0ur7moKgq2XHkDkiYdN8bzkp5uLBd0Faxl6EZrUnpqDv
X-Gm-Gg: AZFdTZfP6xgsNr43Wp6ak18AIpzF4sdUPKLlQpphZ2iRb+Db5YnA+sAs/Slz8lckj6B
	Ihxp5sxphZQ1Let4M8HAodjVns0qJD7EA+/XxOS6DVlwckQ0AtLffIVKDVK7LtHud4ul8IMCXld
	rsCifB3xA7EJS7EVlz7azm7HEwwFL9eGkZaMLze2UGnpXG3PUcuBy5TyYKBdv7B40ZCuo4wg8OY
	kaNb2kkBOFcPHlOJVTIs3QTp1BVcHogtjcAmAxPwGvxLoL03qAiy70380sGAJuF29h1j6noQ0/p
	bDsAbovT8N1JPUxO6h+WDl/FYk1suUVxVY5UUzRV3BPJnhsvLEdR7NwaxhdDv7xfohvKyn0MXzC
	Imi7xn29Yp2Yl8TOis6RSjh5XBU4KzHtmyoO2s8hXBKG+cCg7CVwbA3f1JBJBZ/XdmrTusvrp6k
	8qk97ebWqYQ04bRH92D43L5on26euXJUkdMaCDb3hprrV1vrerVzB4hyzQ6PEs4QLARg3RG2Bdy
	ZENO5WKfGTAO1YeZGfeUKdugCeK8WzJvHAj0NQbmKvpHLC37putDmAR9LJxKwWwEopyNn5pvBSW
	LOxhwVmegGtP3YVOITuYVlbE2WU8hTJ/y/B1vqcmOdG1PZRkMSt9+7gxA9s=
X-Received: by 2002:a05:7300:1894:b0:386:b826:3f9 with SMTP id 5a478bee46e88-389e35bba23mr986590eec.7.1796953777482;
        Thu, 10 Dec 2026 17:49:37 -0800 (PST)
Received: from yyh-VMware20-1.lan ([45.32.131.238])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e77b9345sm421822eec.24.2026.12.10.17.49.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 17:49:37 -0800 (PST)
From: Yanghan Ye <yyh94306@gmail.com>
To: Felix Fietkau <nbd@nbd.name>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Ryder Lee <ryder.lee@mediatek.com>
Cc: Shayne Chen <shayne.chen@mediatek.com>,
	Sean Wang <sean.wang@mediatek.com>,
	linux-wireless@vger.kernel.org,
	linux-mediatek@lists.infradead.org,
	stable@vger.kernel.org
Subject: [PATCH wireless] wifi: mt76: skip WED RRO queues in generic DMA RX cleanup
Date: Thu, 10 Dec 2026 17:49:32 -0800
Message-ID: <20261211014932.2958132-1-yyh94306@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_174938_557784_8DADECDB 
X-CRM114-Status: UNSURE (   7.09  )
X-CRM114-Notice: Please train this message.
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

From: Shayne Chen <shayne.chen@mediatek.com>

mt76_dma_rx_cleanup() previously skipped RRO data and MSDU-page queues
only when WED or NPU offload was active, falling through to
mt76_put_page_pool_buf() when neither offload was enabled. Even without
WED or NPU, RRO data buffers are tracked via rx_token (and freed by
mt76_free_pending_rxwi()), RRO MSDU-page buffers are registered via
rx_rro_add_msdu_page() (and freed by the MT7996 RRO teardown path), and
RRO IND / RXDMAD_C queues do not hold page-pool buffers. Freeing them
again in mt76_dma_rx_cleanup() causes double-free warnings on rmmod.

Skip all MT_QFLAG_WED_RRO queues unconditionally in
mt76_dma_rx_cleanup(), which also subsumes the separate WED/NPU RRO
guards.

Fixes: b1e58e137b61 ("wifi: mt76: mt7996: Introduce RRO MSDU callbacks")
Cc: stable@vger.kernel.org
Signed-off-by: Shayne Chen <shayne.chen@mediatek.com>
[Yanghan Ye: consolidate the now-redundant WED/NPU RRO continue guards]
Signed-off-by: Yanghan Ye <yyh94306@gmail.com>
---
 drivers/net/wireless/mediatek/mt76/dma.c | 11 ++---------
 1 file changed, 2 insertions(+), 9 deletions(-)

diff --git a/drivers/net/wireless/mediatek/mt76/dma.c b/drivers/net/wireless/mediatek/mt76/dma.c
index f5203f3..14cec48 100644
--- a/drivers/net/wireless/mediatek/mt76/dma.c
+++ b/drivers/net/wireless/mediatek/mt76/dma.c
@@ -908,17 +908,10 @@ mt76_dma_rx_cleanup(struct mt76_dev *dev, struct mt76_queue *q)
 		if (!buf)
 			break;
 
-		if (mtk_wed_device_active(&dev->mmio.wed) &&
-		    mt76_queue_is_wed_rro(q))
+		if (mt76_queue_is_wed_rro(q))
 			continue;
 
-		if (mt76_npu_device_active(dev) &&
-		    mt76_queue_is_wed_rro(q))
-			continue;
-
-		if (!mt76_queue_is_wed_rro_rxdmad_c(q) &&
-		    !mt76_queue_is_wed_rro_ind(q))
-			mt76_put_page_pool_buf(buf, false);
+		mt76_put_page_pool_buf(buf, false);
 	} while (1);
 
 	spin_lock_bh(&q->lock);
-- 
2.43.0


