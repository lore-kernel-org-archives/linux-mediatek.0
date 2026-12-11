Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60ACC606A31A
	for <linux-mediatek@archiver.kernel.org>; Fri, 11 Dec 2026 01:50:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qJVo/0su;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nzWLWeA2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=PmIEjQaOSu9nf3hGKIEXnvXrv7C3CfqQZ7CBe9WhBbo=; b=qJVo/0suBF8Tt8tNZ2qf7tfG9/
	xoHu09rla3K+BBWKrlKFzXx2dNdPdTWBQb/fiqoNS/LObip67RTdSJ5IpZtPnmswEB5EivfKECGga
	7inkDSAoTmbonIXBanBAozm7rMh4AdociI6vtZgmwh3sfinmNxG9tAwT855MdE8SaWVKa8RLADNxN
	D89X10ZPjUYVV1/HE3yRBXsyLRc5Z4vjoTDj7X0GpRGD42POgVcdcIi/H4GnYcXzNvhpIIwf8hhAk
	zubJWDoQUk7entn0999E4+MKKbdP7rrjBHRNZY89CY8uCix0Oe6HEh85ieQWVyxJSeg/tjp59aouP
	NCNkFi1g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbpmM-0000000H37N-0XC2;
	Fri, 11 Dec 2026 01:50:34 +0000
Received: from mail-dy1-x1331.google.com ([2607:f8b0:4864:20::1331])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbpmJ-0000000H36x-37Kn
	for linux-mediatek@lists.infradead.org;
	Fri, 11 Dec 2026 01:50:32 +0000
Received: by mail-dy1-x1331.google.com with SMTP id 5a478bee46e88-387486ad5abso720423eec.0
        for <linux-mediatek@lists.infradead.org>; Thu, 10 Dec 2026 17:50:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796953831; x=1797558631; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=PmIEjQaOSu9nf3hGKIEXnvXrv7C3CfqQZ7CBe9WhBbo=;
        b=nzWLWeA2ZmCD0hO9VVe8Ch5HrXhpWidrMXUB7u++eGfnnz+47K/c4GUqk980Pr12LJ
         K0ENmWhI3C/U0+o8sUZ5L9LxQqK/aszrJGF9JgRJwJg7Cuwyeo5JZ7gS2nyWKQ2uvN8Q
         MBeOExYJyPj2e7eUsglcLR0p6O95F8e3uBvw3JDw7AD5eFCb1qdiQ0ekAxdhQSTlAY5n
         /SF4fryxJ92LsP7yhHbJ0kANs3v6s1OXVkFP4SOaZ970JdSIdaFD0oQbBdxXeVNVeYj1
         QuFpuv7kDXnU1D2h4vkcPusThdcwleV5je+GC+ntCaVYpSvMLDhFX6Cvvn6lUf2I9Zrt
         +Pyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796953831; x=1797558631;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PmIEjQaOSu9nf3hGKIEXnvXrv7C3CfqQZ7CBe9WhBbo=;
        b=YgjKv74ZpnOmiWHTKYinyvVJj5QbzJ4hAy7nHpJnCozY0cNKirWuJ/kjtbhArpUB8F
         kdhD+cBQR1iflrfbvQ4Yc9qXK8dhDkW7WkPadvwpfOycln0NNB4AsDTDvA+66wmanZAo
         XLtsz7zK5YgJsDcrGXv0KTyouIUIEeSHLU/xJK+QAf2UKHyf0rjVTt0hdaQueRiYv+Go
         yy7sVUvpyXGeXvBTcPCUtk8AGlS4SepnJcoTkI6r+J3U1Op4gcqbBAcwwr+VFUTlZYHM
         Fe8vvnpoYonO+Kb6cV8VysEWTv7Su16Y2wZ+qmUytlxtqeSyYhZ2bvaWv2S9Keten5aO
         aXyw==
X-Forwarded-Encrypted: i=1; AL+hErFgqUCvkUqAUEiuocnbx+KHmZ8nrHAue/atplkXtjStEx3od69zgzQnQGyRsGwhBmRuN/VowLvXW4y/SxRDcA==@lists.infradead.org
X-Gm-Message-State: AB4q+uF6YKhJ89LXhFzWqQ3j7w/CXSaGLxtEQx51KhRIws8E004TcrNQ
	qpE7NMp7ZBRwy9ZWWfI3CfR3KQ+6Z47+dUB6+txxq5WBKy9ZS/Kr4zeD711LNg==
X-Gm-Gg: AZFdTZc3QinwZP/TSMVDChpu7Hdw81MddsgLY0UUUYaRZOgpBObFvvrfz3q0gZBrDTx
	/xrjqW4lYoZIpPZlphsF++3X6m4Igc24AH64T5YoQAJZ++DDv9CQTprPmfmk1NNTVaYN9ciSnll
	XKfMcKftfcwbMOqzrTEmZ/sHi0PLhywqU9TvIwW+dCQhLetG0rB4xw9Y8qJdExlDCRzfr13I3hT
	iiPpVFQccQh/DdGZTZUHAr67os3GmHPXlNB8Z1Kv2W8QUbsJ3PwnYwtl8SZLlNngzDI040du33I
	2qd+FPJeo7YGY5lc7h3s5KLhQjtMXx2lW0JpbT0mE1r1Y08kDZDYCF9huf/5e1n18GiNQNIor9T
	yUmPS1c++BSgMCAZ+KD1oUISIec/UHfGSyxhqZZShDu2ZjPUzclxF8GGvHaJsLLHA5zSfBYTccT
	oawyJUFfRADodnKvXLAdo2Bva2ISSxEJ+h7laOKu/kCxdSc0VIABFNYTjn6aLUCDDkcW6b5plj1
	NoAPV0FtrhNFpZbgItqAYhHNNAj+v6QcRCVq8B9FQzBr1KrcdA0eejgR/xCbqSro4hD+p/5t9M5
	4xHpeMFt3Y2TCj2tw6iq9We/3CUFa0iGZvKa
X-Received: by 2002:a05:7301:e2b:b0:386:b54a:7f6e with SMTP id 5a478bee46e88-389e362392emr999910eec.6.1796953830831;
        Thu, 10 Dec 2026 17:50:30 -0800 (PST)
Received: from yyh-VMware20-1.lan ([45.32.131.238])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e7460b94sm668411eec.3.2026.12.10.17.50.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 17:50:30 -0800 (PST)
From: Yanghan Ye <yyh94306@gmail.com>
To: Felix Fietkau <nbd@nbd.name>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Ryder Lee <ryder.lee@mediatek.com>
Cc: Shayne Chen <shayne.chen@mediatek.com>,
	Sean Wang <sean.wang@mediatek.com>,
	linux-wireless@vger.kernel.org,
	linux-mediatek@lists.infradead.org
Subject: [PATCH wireless-next] wifi: mt76: mt7996: skip NPU TXD allocation when NPU offload is inactive
Date: Thu, 10 Dec 2026 17:50:26 -0800
Message-ID: <20261211015026.2959805-1-yyh94306@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_175031_799633_A022AB00 
X-CRM114-Status: UNSURE (   7.51  )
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

mt7996_npu_hw_init() allocated six coherent DMA TXD buffers before
checking whether NPU offload is active, wasting coherent memory on
systems without an active Airoha NPU.

Return 0 immediately when mt76_npu_device_active() is false.

Fixes: c2efd5fe1546 ("wifi: mt76: mt7996: Store DMA mapped buffer addresses in mt7996_npu_hw_init()")
Signed-off-by: Yanghan Ye <yyh94306@gmail.com>
---
 drivers/net/wireless/mediatek/mt76/mt7996/npu.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/net/wireless/mediatek/mt76/mt7996/npu.c b/drivers/net/wireless/mediatek/mt76/mt7996/npu.c
index 3fb9f39..9703347 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7996/npu.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7996/npu.c
@@ -560,6 +560,9 @@ int mt7996_npu_hw_init(struct mt7996_dev *dev)
 {
 	int i, err;
 
+	if (!mt76_npu_device_active(&dev->mt76))
+		return 0;
+
 	BUILD_BUG_ON(ARRAY_SIZE(dev->npu_txd_addr) % 3);
 
 	for (i = 0; i < ARRAY_SIZE(dev->npu_txd_addr); i += 3) {
-- 
2.43.0


