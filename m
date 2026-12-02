Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02853606A322
	for <linux-mediatek@archiver.kernel.org>; Wed,  2 Dec 2026 01:01:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=UECASAM+;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=Nlds61kI;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ImnpjAY2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=0WLoSOKVk8sYX+/sOw+0oerdFGEwHlyPHS/gwAQar7E=; b=UECASAM++Ke9Jz
	6kklQ5tsIWvda9RdS9GcfmDl+LpElJRtndMsA9sKCZX9PRPbww+cxGEuDN9fjMwB/6hRKGSL/LDuw
	LnmMJIC7tbWhDIy3OoPzyh5W8n2pdXGRd2t6Mncr1ToZZKxh6gw5AEbEvhLvJJP8z1Hp0aoc5Bqvx
	bKOaNejcE2gsVzLoz6oWbJx+oUapXBhlBO0u6KoTlCxwkqN+bcWkXRIn9/FA9KD+nKm3YuWCia6di
	qq9H2Jet1/UkgTDuAvos0REA63ynZ+Fc7E4EiazsVdutlZGHgHjIsm0fjHPorxxD8uRHoz0kgbss4
	/F9rTeis1gm/liAGrxAA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYYjN-00000009pzI-2M6Y;
	Wed, 02 Dec 2026 01:01:57 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYYjK-00000009pxg-3Of7
	for linux-mediatek@bombadil.infradead.org;
	Wed, 02 Dec 2026 01:01:55 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=0WLoSOKVk8sYX+/sOw+0oerdFGEwHlyPHS/gwAQar7E=; b=Nlds61kIRq+OjZNd6OyXV9rzH1
	tDuWARYk5CbFLddBLD+0R9ZF00sxnS05bwadKeAmVYWewZMhevzPJldUI+wGjwdBfGzeVHFmmCuQj
	HfYhDsKLMgPPqQczlLxuVR2wGYauKXoJ8ODZI5E/NO6InSL4Ou5/1VF//zocVC6axjKdA0iFdpIhJ
	PUDCh7LCzPAsPj9MTqhvet9QoPOlrsB+mq0e6aHIS8triYXnrAlGog1OJqet0i0r2EKDCM3IPO9O+
	HVpWh1sv5JGYnbtSillu83EeXbjMH/MPO3zTRrQIhtSSrqizUfyWP6WWntbqlsIpHk+d+Uq6VwZwE
	qQkpNKqQ==;
Received: from mail-dy1-x1332.google.com ([2607:f8b0:4864:20::1332])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYYjE-0000000BfBO-1ERK
	for linux-mediatek@lists.infradead.org;
	Wed, 02 Dec 2026 01:01:51 +0000
Received: by mail-dy1-x1332.google.com with SMTP id 5a478bee46e88-385c497bf94so572500eec.1
        for <linux-mediatek@lists.infradead.org>; Tue, 01 Dec 2026 17:01:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796173306; x=1796778106; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0WLoSOKVk8sYX+/sOw+0oerdFGEwHlyPHS/gwAQar7E=;
        b=ImnpjAY2ixn/fMZESHTnvdulI6NKaYul187zwcMaEBY3ZNUnHBipoQdiBQPnTy52ol
         Yfsi30fFuh1IzObV1ZXm1NeRXuFO7IIP9iY7ormHnsEKSsRqiNaLvkLfJwbbC3Ug/8LL
         cP7bAG2NNwjl8ZeTW1e6LnPNHV33gEUCt2JtddrJUNs6oOSacNuH0otd0oQXWNoAssy5
         +9CJiyTzHRVPn2nHVneThfiRMff8jWqucQjtWs6ONaAAWH3msxcTbIV1k5IpASrC22V6
         K8fXKkM0Wt4Y5Ne2EbM3x5WT/Yn6CzB04Db5l1PBdtjh/PgEIzv6yoeuYpkyhQLsrzd8
         xKjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796173306; x=1796778106;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0WLoSOKVk8sYX+/sOw+0oerdFGEwHlyPHS/gwAQar7E=;
        b=20w8tkziWkHkXoWyk1JLk+JArG9fhnVLIWs/E0B9LQGf17mvSkD16761b62OBbTcSE
         K/61/wVm+viT6vXtn4wcN/xssoUsddhqgpqLdqL/Ot5DkcQ5XWH0VOSMsccl8wcGBVSU
         Vs6Y3PoMSSLzReOIka1qWu76l7I/cyfOFniH9K7nA3n+x3rmQURPlt1imsGr8wYtSGq9
         NMierSDVrIyU0+4ZQ5oYKU/rUpUaFGncpt4YJIP2Ndyd4Lt0/hKBM9v0MPuB7ZLU8dyu
         Q+zZprwuYNFa9zWCMdOLlrcNbcOZiWPIS2S1fQ7j7wcKMdCxYZfrek6T9+q+yC0RE1cI
         R4aQ==
X-Forwarded-Encrypted: i=1; AL+hErHaEd2f8JbEsexuX62jwzYD3FOeuIuJ1MLSDB4UN5JKGHOggJC0okgGR+eFy5EFnuRaesvu8T/O5si3Gu6LDQ==@lists.infradead.org
X-Gm-Message-State: APuU4Z80KUwKSDUDRXESR7uHqYb6s+JW21aXUHotsdklfU2qNLAq4jol
	YxR6qHuDqLrXteAvkJgVbsZCGS8ly/iqvcM2feCsoNieV5KnzS4rjRgf
X-Gm-Gg: AZFdTZcvtpwDHxegfFtDrk1DnnxtkyNuc4tKcQslhonpzkr4EmnozWGCGn8nWrrl0m7
	gELVirHb5+DA+zxMTPzyzYiTkzZQ5EIzUyN74ZXKH9g4MAVWkpbtUVSkCvUky/mgwVaCk028tn7
	V3IoJkNe+1eweoHi+xWsuoKy9J8aWM0UX/hZSEZlajIdEGa+ciGcqqXLXrDHpz8haEDZSH1E3mL
	oDzsGhv077tyFOPs51jBlRnHEdpIpw6X/LVeDi5YtYKvHLpDEQn+GkEeaSe+I1d2V8lUyNdPMFr
	IdDfOq3L6wmHqmrDsqDLmis6M7zvdT4nyQitlY3lZx//YlJD4R6yEuDBpkc/YUHwN/ftUc3n5p0
	aY6s3AXRGsM8FAyUStktqp8NC85Nl7oWiJpC5H2Xoz4aWZJ5wHq6P6ya1ewlQGad5ZSPG/p6hpD
	UEXXBFcH2HcetqyRMPsVzSEMiH20m1xOlBLA5Ym0XMfw5LsOnwU3R6yg8dbfazPiRyLQIvROJqn
	S434Frl5BCG0Zi5Sz0PebpZnXmCaKNX4maE1/cq5yKZ3w6MBZYG6x/n+MdzHbW5v1n4icREvtXg
	DfMdP/AD+G07gXY+w2g7FPsQlfF92ipFC7BVaE+8r7ct/YaDywr3RA==
X-Received: by 2002:a05:7300:d401:b0:362:fa87:2aa6 with SMTP id 5a478bee46e88-38569256f32mr34296719eec.0.1796173305073;
        Tue, 01 Dec 2026 17:01:45 -0800 (PST)
Received: from csl-conti-dell7858.ntu.edu.sg ([155.69.195.57])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd40c5sm138917113eec.10.2026.12.01.17.01.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 17:01:44 -0800 (PST)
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
Subject: [PATCH mt76 3/3] wifi: mt76: mt7996: fix out-of-bounds read in mt7996_mac_add_txs
Date: Wed,  2 Dec 2026 09:01:30 +0800
Message-Id: <20261202010130.442099-4-maoyixie.tju@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261202010130.442099-1-maoyixie.tju@gmail.com>
References: <20261202010130.442099-1-maoyixie.tju@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_010149_912761_1AA4C5A3 
X-CRM114-Status: GOOD (  12.80  )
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

mt7996_queue_rx_skb() walks the TXS entries up to skb->len. An skb of
several DMA buffers from mt76_dma_rx_process() is not linear, so
skb->data only covers skb_headlen(skb) bytes, and the loop reads past
the head buffer of the skb.

Bound the walk by skb_headlen(skb). For a linear skb both lengths are
equal.

Found with a CodeQL-based static analysis tool. Reproduced in a
userspace harness under AddressSanitizer. Not tested on hardware.

Fixes: 98686cd21624 ("wifi: mt76: mt7996: add driver for MediaTek Wi-Fi 7 (802.11be) devices")
Cc: stable@vger.kernel.org
Signed-off-by: Maoyi Xie <maoyixie.tju@gmail.com>
---
I used an LLM to help write the harness and this patch.

 drivers/net/wireless/mediatek/mt76/mt7996/mac.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt7996/mac.c b/drivers/net/wireless/mediatek/mt76/mt7996/mac.c
index dfce362a0cc9..7a33f5ec0551 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7996/mac.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7996/mac.c
@@ -1715,7 +1715,7 @@ void mt7996_queue_rx_skb(struct mt76_dev *mdev, enum mt76_rxq_id q,
 {
 	struct mt7996_dev *dev = container_of(mdev, struct mt7996_dev, mt76);
 	__le32 *rxd = (__le32 *)skb->data;
-	__le32 *end = (__le32 *)&skb->data[skb->len];
+	__le32 *end = (__le32 *)&skb->data[skb_headlen(skb)];
 	enum rx_pkt_type type;
 
 	type = le32_get_bits(rxd[0], MT_RXD0_PKT_TYPE);
-- 
2.34.1


