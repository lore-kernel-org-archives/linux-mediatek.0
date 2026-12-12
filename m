Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2165A606A33B
	for <linux-mediatek@archiver.kernel.org>; Sat, 12 Dec 2026 00:44:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=husJX9kY;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Bm1UFng4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=qFxtXmJP3re2jszJ7vsvkeVsQI+/r44n9TnTSqWsmPs=; b=husJX9kYqHttl6
	HRnzwk5dj/FVbkTGmQRnsZrHFh7VrphVfK/fl24Zx6bPYb3svVKsx1G0ttz4PmqtuP5lAUACn37KT
	P1JrayknqU5dkc5oxLPzdU1NnDTaYU4yV3jpnDPpqjm1Nc0+6EM7Q2ujdbBmXB+ouBsFaXCpeWxu8
	a39U6VCZ1OzKp+iS1J+XgDsgFkKY3lixhdFYjf9Su+ebK2BwIgiVJpD9HfRMYSSrs0PqNH0Tkv3zm
	/mjXdVFXSmQ1jYH8uSwKXNdon2h2zLqr1FSAyE6/mYL8ceeeOly43V3w36/h/EelqL0F2YKmNBBLR
	5FZQzU+CpbyabQmlMXtg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcBEG-00000002GfW-2u3I;
	Sat, 12 Dec 2026 00:44:48 +0000
Received: from mail-wm1-x32a.google.com ([2a00:1450:4864:20::32a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcBED-00000002Gdq-1rIR
	for linux-mediatek@lists.infradead.org;
	Sat, 12 Dec 2026 00:44:46 +0000
Received: by mail-wm1-x32a.google.com with SMTP id 5b1f17b1804b1-4bc309cb7afso4873445e9.2
        for <linux-mediatek@lists.infradead.org>; Fri, 11 Dec 2026 16:44:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797036283; x=1797641083; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qFxtXmJP3re2jszJ7vsvkeVsQI+/r44n9TnTSqWsmPs=;
        b=Bm1UFng4yQZX+KMKm4DIcdVxnBtRFPEHo7eP9E6McozqZ2SCg1f9iXFFm7crGzkXl3
         RjnxAKp0gAd6aXn1Mr4llxX0vRA1awTRrZheM1iB1ClVTxCabaWO2TG6DB8iuchMYe0m
         2X86oHWo9uVgB6qrQNTJtroDz9+rZGSEY1Lyt6DeG7MqZDU8ac4GD1rDPDYYcXWfW53K
         y5ayz6+FbYSavvoEOw3Mu9s8jEfq374aS6NsoYY+OkY+qMEJeJmNyOv6uz6anQHqIxI7
         A6xqpBjRa9Yqr502lq7gFta+matoxy1i9iCFtamh7YuRk8gN4E56KCl1s2PPQV7X7Raj
         7ioA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797036283; x=1797641083;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qFxtXmJP3re2jszJ7vsvkeVsQI+/r44n9TnTSqWsmPs=;
        b=e+QH+NT583g9ufCENESES3Cxu7bmf+67fFsGQDWoVOHo2EYYa1m6vrJNB1a5c4UHrP
         0914f/4uGUAGgI0ezQhmFLMBsoE2Z5SQhEd0ENVE6tqugcZ2+GhOoM0TTVG7/NIDzDB/
         VdeDrHym8dHf6An479pmSGkum0rZKjZvDfR7cZ7IzludNQ0sO4/A7LFWKqriwGX0CyUM
         jTjbGKDMZezqVU8d8MtI0R9cL6Emy0S6pjzEnicUW+Dw+1GOzM2lqkrXULddaHkl6zht
         7xKzympnPCxsEUdXhs2Su2S9fBIBGNMg0Vz+TUt61pEnA1S6qNdP2tZOsZ0803yVFs0a
         G9pQ==
X-Forwarded-Encrypted: i=1; AL+hErFbJ3WAylEKofKhbiUwGt1HoOtPJtZkvNjmof5KcUSyDRLscuegKV7AZhdLkhUcT3qalz6WY4PfPSk2BHYuNQ==@lists.infradead.org
X-Gm-Message-State: APuU4Z+ss/ZfDUtrQFzWug65hsFRC3NcftEsXqUafz/ezJ9vNTVL1Ske
	CeWLWX6HlTv/Xt69Zh9WcTSCLF3PPkm8MW40ly/UzNOu3AAhC0gDAbc=
X-Gm-Gg: AZFdTZfsVBa0dhP5YgfnOT+2tojKKtXC5rW5R9fl330UONJndMilZ/M0RC3SoUXQthY
	8Yva4AzO1enE36f3a4dJr+rlnLEa8JqWwnueMuiNrcJu49nLmF5E/NACYB2q88AUYjvJtlDDKwL
	wW1wM6NB9bt9HFHEVUHyaT0R19a6LwExh/ooeVrCVZhylqKMXr5z/IzUq9W5+8K/NDdUtFNxpS3
	fxGuMz6p5dBV0oCTnXR6BuQzcl207oMb88f/FVC+CvwZWO5IIWKtab58Efeipzb9aQ4zwbGBhUX
	U5ukfJigFbctiK53OGcTN+u9NbRmrnEUE23hdrIQmtOe5ZUeFma2H6GKFhHr2Oz32O0cDXodHE5
	ceUv6sNXXss/ofOgC2EFaEdNA1ZqlfyL1qr2m64q2rAR01pHwYN8TU7Jotd5+kOIp0NIb55fyp0
	nClklkVinuNH/OBMexX6Iv+33q5gDxWXpJIeZiAibgf66HYZKk0WtPDpsCcXGxXVmDxfns4Lyz+
	0n+bv1sDkaeod/1X9Z4rammpJN/CPPA+wZVABiQROLY2KcFM6EGCPDiGN4JNsoP1SAmiFJDukIe
	rlJTPwdWYEMr+8MEJC4gWO+adx4f3weFk+zbWn8ml80epcbZOspgzMJ1Vvn7GmaJxnmB4Ov5j7V
	aBYHvjWA6Tws9O6ce
X-Received: by 2002:a05:600c:468a:b0:4bc:2553:87af with SMTP id 5b1f17b1804b1-4bc34d7e6cbmr401885e9.33.1797036283493;
        Fri, 11 Dec 2026 16:44:43 -0800 (PST)
Received: from gm-5411 ([193.207.133.9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e341e7ab52sm9159988f8f.28.2026.12.11.16.44.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 16:44:43 -0800 (PST)
From: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
To: Andi Shyti <andi.shyti@kernel.org>
Cc: Wolfram Sang <wsa+renesas@sang-engineering.com>,
	Qii Wang <qii.wang@mediatek.com>,
	Oleksij Rempel <o.rempel@pengutronix.de>,
	linux-i2c@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Eddie Huang <eddie.huang@mediatek.com>,
	Wolfram Sang <wsa@kernel.org>,
	Liguo Zhang <liguo.zhang@mediatek.com>,
	Xudong Chen <xudong.chen@mediatek.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Jun Gao <jun.gao@mediatek.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Subject: [PATCH 3/4] i2c: mediatek: reset hardware before unmapping and freeing DMA buffers
Date: Sat, 12 Dec 2026 01:44:15 +0100
Message-ID: <20261212004418.25588-4-gianfranco.mariotti94@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261212004418.25588-1-gianfranco.mariotti94@gmail.com>
References: <20261212004418.25588-1-gianfranco.mariotti94@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_164445_527414_5E51002E 
X-CRM114-Status: GOOD (  13.44  )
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

In mtk_i2c_do_transfer(), dma_unmap_single() and
i2c_put_dma_safe_msg_buf() are called before checking for transfer
timeouts or ACK errors and before mtk_i2c_init_hw() resets the I2C and
APDMA engines. On a stalled or NACKed transfer, the live APDMA engine
remains pointed at an unmapped and kfree()'d bounce buffer until
mtk_i2c_init_hw() runs; in addition, passing xferred = true
unconditionally overwrites caller read buffers on failed transfers.

Check for timeout and ACK errors and reset the hardware via
mtk_i2c_init_hw() before unmapping DMA and releasing the bounce buffers,
and pass !ret for the xferred argument of i2c_put_dma_safe_msg_buf().

Fixes: ce38815d39ea ("I2C: mediatek: Add driver for MediaTek I2C controller")
Fixes: fc66b39fe36a ("i2c: mediatek: Use DMA safe buffers for i2c transactions")
Cc: stable@vger.kernel.org
Signed-off-by: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
---
 drivers/i2c/busses/i2c-mt65xx.c | 41 +++++++++++++++++----------------
 1 file changed, 21 insertions(+), 20 deletions(-)

diff --git a/drivers/i2c/busses/i2c-mt65xx.c b/drivers/i2c/busses/i2c-mt65xx.c
index 45d0d7156d6e9..c276a862c12cb 100644
--- a/drivers/i2c/busses/i2c-mt65xx.c
+++ b/drivers/i2c/busses/i2c-mt65xx.c
@@ -1007,6 +1007,7 @@ static int mtk_i2c_do_transfer(struct mtk_i2c *i2c, struct i2c_msg *msgs,
 	u8 *dma_wr_buf = NULL;
 	dma_addr_t rpaddr = 0;
 	dma_addr_t wpaddr = 0;
+	unsigned long time_left;
 	int ret;
 
 	i2c->irq_stat = 0;
@@ -1194,47 +1195,47 @@ static int mtk_i2c_do_transfer(struct mtk_i2c *i2c, struct i2c_msg *msgs,
 	}
 	mtk_i2c_writew(i2c, start_reg, OFFSET_START);
 
-	ret = wait_for_completion_timeout(&i2c->msg_complete,
-					  i2c->adap.timeout);
+	time_left = wait_for_completion_timeout(&i2c->msg_complete,
+						i2c->adap.timeout);
 
 	/* Clear interrupt mask */
 	mtk_i2c_writew(i2c, ~(restart_flag | I2C_HS_NACKERR | I2C_ACKERR |
 			    I2C_ARB_LOST | I2C_TRANSAC_COMP), OFFSET_INTR_MASK);
 
+	if (time_left == 0) {
+		dev_dbg(i2c->dev, "addr: %x, transfer timeout\n", msgs->addr);
+		i2c_dump_register(i2c);
+		mtk_i2c_init_hw(i2c);
+		ret = -ETIMEDOUT;
+	} else if (i2c->irq_stat & (I2C_HS_NACKERR | I2C_ACKERR)) {
+		dev_dbg(i2c->dev, "addr: %x, transfer ACK error\n", msgs->addr);
+		mtk_i2c_init_hw(i2c);
+		ret = -ENXIO;
+	} else {
+		ret = 0;
+	}
+
 	if (i2c->op == I2C_MASTER_WR) {
 		dma_unmap_single(i2c->dev, wpaddr,
 				 msgs->len, DMA_TO_DEVICE);
 
-		i2c_put_dma_safe_msg_buf(dma_wr_buf, msgs, true);
+		i2c_put_dma_safe_msg_buf(dma_wr_buf, msgs, !ret);
 	} else if (i2c->op == I2C_MASTER_RD) {
 		dma_unmap_single(i2c->dev, rpaddr,
 				 msgs->len, DMA_FROM_DEVICE);
 
-		i2c_put_dma_safe_msg_buf(dma_rd_buf, msgs, true);
+		i2c_put_dma_safe_msg_buf(dma_rd_buf, msgs, !ret);
 	} else {
 		dma_unmap_single(i2c->dev, wpaddr, msgs->len,
 				 DMA_TO_DEVICE);
 		dma_unmap_single(i2c->dev, rpaddr, (msgs + 1)->len,
 				 DMA_FROM_DEVICE);
 
-		i2c_put_dma_safe_msg_buf(dma_wr_buf, msgs, true);
-		i2c_put_dma_safe_msg_buf(dma_rd_buf, (msgs + 1), true);
+		i2c_put_dma_safe_msg_buf(dma_wr_buf, msgs, !ret);
+		i2c_put_dma_safe_msg_buf(dma_rd_buf, (msgs + 1), !ret);
 	}
 
-	if (ret == 0) {
-		dev_dbg(i2c->dev, "addr: %x, transfer timeout\n", msgs->addr);
-		i2c_dump_register(i2c);
-		mtk_i2c_init_hw(i2c);
-		return -ETIMEDOUT;
-	}
-
-	if (i2c->irq_stat & (I2C_HS_NACKERR | I2C_ACKERR)) {
-		dev_dbg(i2c->dev, "addr: %x, transfer ACK error\n", msgs->addr);
-		mtk_i2c_init_hw(i2c);
-		return -ENXIO;
-	}
-
-	return 0;
+	return ret;
 }
 
 static int mtk_i2c_transfer(struct i2c_adapter *adap,
-- 
2.25.1


