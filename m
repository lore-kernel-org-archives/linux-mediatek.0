Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28B73606A31D
	for <linux-mediatek@archiver.kernel.org>; Wed,  9 Dec 2026 07:13:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ThXv3WdB;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PDEdGm4K
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=S7coD2IU51XEqW/oM07wxUYk+fnXQmQ2ljslR5ZOsEM=; b=ThXv3WdBc/JHSsBQLfAUKNUrde
	5zgojkmg+QecUS9ETHD13z/pOJmgLkXYW/5MnsimQek3xuKOCKoDmlc15A6h3BfNbHF4L6D6HM5RF
	AHRwr7vhHnQe3w7VFm+YIg9SEB99PyTf2G7g+OAhP5ulsxFVCvMWJh2syK63jLRejHDNWEARqOWPP
	Fk1zgz9m8SITtzL+gvQcSGi0GQrsY9287+qkHPXhh0Url0D0LlhFqJX/JvzRYAep4PHIr0cxI3G/e
	2J1Pv7pLdvIqySPn/psCfZDxlkZ0npFgzf1oeR5RSOa0dKBpczD11EABE1XTJ4vS9HBZc4pEGKI7l
	Xeq9QhUQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbBrI-0000000B2lg-3OGN;
	Wed, 09 Dec 2026 07:13:00 +0000
Received: from mail-wm1-x331.google.com ([2a00:1450:4864:20::331])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbBr1-0000000B2ig-2H6V
	for linux-mediatek@lists.infradead.org;
	Wed, 09 Dec 2026 07:12:59 +0000
Received: by mail-wm1-x331.google.com with SMTP id 5b1f17b1804b1-4a35a60499eso3288455e9.0
        for <linux-mediatek@lists.infradead.org>; Tue, 08 Dec 2026 23:12:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796800361; x=1797405161; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=S7coD2IU51XEqW/oM07wxUYk+fnXQmQ2ljslR5ZOsEM=;
        b=PDEdGm4KzPlYcAvFBb245BZjvNpSfOJo1wBC/Fhsm2U3KP/yXvU1PoF4k6cNBrCUFk
         iRKny4a8ICUyntpYjfN7gO002v2wyCO8mJq391czNm30tdTVm6mT44rmLKfPOFV4ceQL
         FQXtXHefqOhieEOfNI2XT7JKsTEr1qxpEUHfub7a7xRYpr4MshMx6lLrT22ue4a3NlcC
         M/jWTxDhWbtrJ4Ko+ttJ/rW5yxo+r6WPjr4sT5TooRmSnQVBDqUyJ+PNmvkl4RjQSMtW
         66UVH08DivYT85Es4HJcBQKJuDBzvVfYtIH1j2aNn8NVRR7Yflt0adsBun+eusZJiPNl
         uvNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796800361; x=1797405161;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=S7coD2IU51XEqW/oM07wxUYk+fnXQmQ2ljslR5ZOsEM=;
        b=IuMSVIQ3KewPNrP7vj62JIWtAuYFX2rmGTqpqJj5JETbkNbfifyORRyNAydWLpUSRB
         2Y3MmFwtRR5rMblSKzbtitKWGg+P2REp/uNB+Xz3HCt9zMAJQduzK6lZdnVKMN7zcf0G
         zCZ40/aeMHmdNO/wcd04oB+mhyh1DbOiNuIjYwufj+hiQX8dMg1/6zOPaBSIAKXtVn02
         emWHi9JSuAVCAzSHyW7IgCqoYAUbgekwDKce/BMlIYRnxucL6Yzdkx6ZLNMxoFC+fEWt
         ztqxqJZHHWiaIh26+O3yjduabxIFxL+k+nG569ACJskYwZ/RmzKWfPYbiD+ZTLtXKSus
         iH8Q==
X-Forwarded-Encrypted: i=1; AL+hErHQF5p3fSIMmBP9jl+SmY3hF1uF0pucQlVXIjMlLKdIrsGbxHrNq0gajjPlQPomts2pqHxY/ZciA5lEzexjfA==@lists.infradead.org
X-Gm-Message-State: APuU4Z8phJ53nM3FT5FmSS3LKtZbwH/DUxT40rlt/heTTjRe2o5WRcCB
	bDkjWRiTZE1UNadmK2mhuxvSVHY6uk8YiC2zXQt28XP9SiXOpX3dNVQ1
X-Gm-Gg: AZFdTZezGz4xXHjHFRGIw343i4viRbLoKuC093rYFoeP4JJUnQRSIF+xO5wIivZktwy
	KdwVvdIe6s3EkEPhbZlkqiwUAUlP/AGoq6+Ub7P0uug1RPVrKRg+oXTRpOvuQAazaiQXqcTko3R
	vew4D9shy8ICQJpV+bF/PFbWQMKPGifJ5VoNqx0ctogBZnAYz9+8HM07fd9YPaXpzfySrqhqwyt
	nK/uoW7UE7sHCopGgwENjELION48MMMJqPOekD+u6A3CDeum2CPMHCBT1si1dR38etiCL7yCl/j
	75I/pXM87atfP1vICNsB28Uhyd35ArQqsRwU5br+P6B8GqeGmImSUZVUmmz64oE5D3ZB7TLzFVo
	w42Jtt0sHH25IaV9/1ojZ5oaBpkImA3c4CqAD/Kutq9UE/7psZJ45wFNKpNwWVFC8qAPD3FiimR
	HoDhhf1h2pk1dcH7ytD+QRMPwJy3sNQuISIiZDSaly4v8w3rBB5gfOocOAoRhdkL1h8fr/4orYH
	DWqSdZbjg33EMjtvo083RlJthRlqXwQdXTkRHrJFUjuIvQhfyqCurLvES0hWeKMRh0H8L9clWMD
	R26k+gmPaIhFa7pRQnT4Z3BKlegK8n9eb6S3lACuRo6RiQxxrdvicc3dOediUDmCQG7NsXr/gNF
	BLsphMuSZAjiTLg6RggQ+ZH9jXxoUpeL9AiSocYYQ5SbiLvUSa6exnjY=
X-Received: by 2002:a05:600c:8b17:b0:4bb:db77:2a61 with SMTP id 5b1f17b1804b1-4bc0ed2ef02mr33937595e9.22.1796800361167;
        Tue, 08 Dec 2026 23:12:41 -0800 (PST)
Received: from Ansuel-XPS24.localdomain (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bc11d10704sm12451905e9.15.2026.12.08.23.12.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 23:12:40 -0800 (PST)
From: Christian Marangi <ansuelsmth@gmail.com>
To: Stefan Roese <sr@denx.de>,
	Andi Shyti <andi.shyti@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	linux-i2c@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Cc: Christian Marangi <ansuelsmth@gmail.com>
Subject: [PATCH v5] i2c: mt7621: rework cmd/wait OPs to support atomic afer variant
Date: Wed,  9 Dec 2026 08:12:33 +0100
Message-ID: <20261209071235.407557-1-ansuelsmth@gmail.com>
X-Mailer: git-send-email 2.55.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_231252_921320_33192809 
X-CRM114-Status: GOOD (  16.40  )
X-Spam-Score: -2.1 (--)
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

It was reported the need for atomic operation on some Airoha SoC that
makes use of I2C bus. Rework the cmd/wait OPs to suppor the xfer_atomic
variant. To support this it's needed to do the readl poll in
atomic context and special handling for device_reset.

Signed-off-by: Christian Marangi <ansuelsmth@gmail.com>
---

Changes v5:
- Rebase on top of linux-next

Changes v4:
- Split to dedicated patch
- Reduce timeout to 250ms
- Disable device_reset in atomic context

Changes v3..v2:
- No related changes

 drivers/i2c/busses/i2c-mt7621.c | 75 ++++++++++++++++++++++-----------
 1 file changed, 51 insertions(+), 24 deletions(-)

diff --git a/drivers/i2c/busses/i2c-mt7621.c b/drivers/i2c/busses/i2c-mt7621.c
index e4fd2709fcbe..9d3508246abb 100644
--- a/drivers/i2c/busses/i2c-mt7621.c
+++ b/drivers/i2c/busses/i2c-mt7621.c
@@ -72,28 +72,39 @@ struct mtk_i2c {
 	struct clk *clk;
 };
 
-static int mtk_i2c_wait_idle(struct mtk_i2c *i2c)
+static int mtk_i2c_wait_idle(struct mtk_i2c *i2c, bool atomic)
 {
 	int ret;
 	u32 val;
 
-	ret = readl_relaxed_poll_timeout(i2c->base + REG_SM0CTL1_REG,
-					 val, !(val & SM0CTL1_TRI),
-					 10, TIMEOUT_MS * 1000);
+	if (atomic)
+		ret = readl_relaxed_poll_timeout_atomic(i2c->base + REG_SM0CTL1_REG,
+							val, !(val & SM0CTL1_TRI),
+							10, TIMEOUT_MS * 250);
+	else
+		ret = readl_relaxed_poll_timeout(i2c->base + REG_SM0CTL1_REG,
+						 val, !(val & SM0CTL1_TRI),
+						 10, TIMEOUT_MS * 1000);
 	if (ret)
 		dev_dbg(i2c->dev, "idle err(%d)\n", ret);
 
 	return ret;
 }
 
-static void mtk_i2c_reset(struct mtk_i2c *i2c)
+static void mtk_i2c_reset(struct mtk_i2c *i2c, bool atomic)
 {
 	u32 reg;
 	int ret;
 
-	ret = device_reset(i2c->adap.dev.parent);
-	if (ret)
-		dev_err(i2c->dev, "I2C reset failed!\n");
+	/*
+	 * Skip device_reset in atomic context as it depends on the
+	 * reset-controller correctly handling atomic operations.
+	 */
+	if (!atomic) {
+		ret = device_reset(i2c->adap.dev.parent);
+		if (ret)
+			dev_err(i2c->dev, "I2C reset failed!\n");
+	}
 
 	/*
 	 * Don't set SM0CTL0_ODRAIN as its bit meaning is inverted. To
@@ -126,27 +137,28 @@ static int mtk_i2c_check_ack(struct mtk_i2c *i2c, u32 expected)
 	return ((ack & ack_expected) == ack_expected) ? 0 : -ENXIO;
 }
 
-static int mtk_i2c_start(struct mtk_i2c *i2c)
+static int mtk_i2c_start(struct mtk_i2c *i2c, bool atomic)
 {
 	iowrite32(SM0CTL1_START | SM0CTL1_TRI, i2c->base + REG_SM0CTL1_REG);
-	return mtk_i2c_wait_idle(i2c);
+	return mtk_i2c_wait_idle(i2c, atomic);
 }
 
-static int mtk_i2c_stop(struct mtk_i2c *i2c)
+static int mtk_i2c_stop(struct mtk_i2c *i2c, bool atomic)
 {
 	iowrite32(SM0CTL1_STOP | SM0CTL1_TRI, i2c->base + REG_SM0CTL1_REG);
-	return mtk_i2c_wait_idle(i2c);
+	return mtk_i2c_wait_idle(i2c, atomic);
 }
 
-static int mtk_i2c_cmd(struct mtk_i2c *i2c, u32 cmd, int page_len)
+static int mtk_i2c_cmd(struct mtk_i2c *i2c, u32 cmd, int page_len,
+		       bool atomic)
 {
 	iowrite32(cmd | SM0CTL1_TRI | SM0CTL1_PGLEN(page_len),
 		  i2c->base + REG_SM0CTL1_REG);
-	return mtk_i2c_wait_idle(i2c);
+	return mtk_i2c_wait_idle(i2c, atomic);
 }
 
-static int mtk_i2c_xfer(struct i2c_adapter *adap, struct i2c_msg *msgs,
-			int num)
+static int mtk_i2c_xfer_common(struct i2c_adapter *adap, struct i2c_msg *msgs,
+			       int num, bool atomic)
 {
 	struct mtk_i2c *i2c;
 	struct i2c_msg *pmsg;
@@ -160,12 +172,12 @@ static int mtk_i2c_xfer(struct i2c_adapter *adap, struct i2c_msg *msgs,
 		pmsg = &msgs[i];
 
 		/* wait hardware idle */
-		ret = mtk_i2c_wait_idle(i2c);
+		ret = mtk_i2c_wait_idle(i2c, atomic);
 		if (ret)
 			goto err_timeout;
 
 		/* start sequence */
-		ret = mtk_i2c_start(i2c);
+		ret = mtk_i2c_start(i2c, atomic);
 		if (ret)
 			goto err_timeout;
 
@@ -181,7 +193,8 @@ static int mtk_i2c_xfer(struct i2c_adapter *adap, struct i2c_msg *msgs,
 			len = 1;
 		}
 		iowrite32(addr, i2c->base + REG_SM0D0_REG);
-		ret = mtk_i2c_cmd(i2c, SM0CTL1_WRITE, len);
+		ret = mtk_i2c_cmd(i2c, SM0CTL1_WRITE, len,
+				  atomic);
 		if (ret)
 			goto err_timeout;
 
@@ -209,7 +222,7 @@ static int mtk_i2c_xfer(struct i2c_adapter *adap, struct i2c_msg *msgs,
 				cmd = SM0CTL1_WRITE;
 			}
 
-			ret = mtk_i2c_cmd(i2c, cmd, page_len);
+			ret = mtk_i2c_cmd(i2c, cmd, page_len, atomic);
 			if (ret)
 				goto err_timeout;
 
@@ -230,7 +243,7 @@ static int mtk_i2c_xfer(struct i2c_adapter *adap, struct i2c_msg *msgs,
 		}
 	}
 
-	ret = mtk_i2c_stop(i2c);
+	ret = mtk_i2c_stop(i2c, atomic);
 	if (ret)
 		goto err_timeout;
 
@@ -238,17 +251,30 @@ static int mtk_i2c_xfer(struct i2c_adapter *adap, struct i2c_msg *msgs,
 	return i;
 
 err_ack:
-	ret = mtk_i2c_stop(i2c);
+	ret = mtk_i2c_stop(i2c, atomic);
 	if (ret)
 		goto err_timeout;
 	return -ENXIO;
 
 err_timeout:
 	mtk_i2c_dump_reg(i2c);
-	mtk_i2c_reset(i2c);
+	mtk_i2c_reset(i2c, atomic);
+
 	return ret;
 }
 
+static int mtk_i2c_xfer(struct i2c_adapter *adap, struct i2c_msg *msgs,
+			int num)
+{
+	return mtk_i2c_xfer_common(adap, msgs, num, false);
+}
+
+static int mtk_i2c_xfer_atomic(struct i2c_adapter *adap,
+			       struct i2c_msg *msgs, int num)
+{
+	return mtk_i2c_xfer_common(adap, msgs, num, true);
+}
+
 static u32 mtk_i2c_func(struct i2c_adapter *a)
 {
 	return I2C_FUNC_I2C | I2C_FUNC_SMBUS_EMUL | I2C_FUNC_PROTOCOL_MANGLING;
@@ -256,6 +282,7 @@ static u32 mtk_i2c_func(struct i2c_adapter *a)
 
 static const struct i2c_algorithm mtk_i2c_algo = {
 	.xfer = mtk_i2c_xfer,
+	.xfer_atomic = mtk_i2c_xfer_atomic,
 	.functionality = mtk_i2c_func,
 };
 
@@ -283,7 +310,7 @@ static void mtk_i2c_init(struct mtk_i2c *i2c)
 	if (i2c->clk_div > SM0CTL0_CLK_DIV_MAX)
 		i2c->clk_div = SM0CTL0_CLK_DIV_MAX;
 
-	mtk_i2c_reset(i2c);
+	mtk_i2c_reset(i2c, false);
 }
 
 static int mtk_i2c_probe(struct platform_device *pdev)
-- 
2.55.0


