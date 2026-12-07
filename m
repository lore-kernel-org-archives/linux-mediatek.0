Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F0AA606A326
	for <linux-mediatek@archiver.kernel.org>; Mon,  7 Dec 2026 16:56:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=R9Jn4Urm;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tf7IIW7X
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=JZJElW6bvH9cCjsyi8m3eCHaB3fYKEyEB3VOmwogQQE=; b=R9Jn4UrmAz947S
	UcEIUodsU48mhS0YWwm0B+78EOvsXLC0ZCYb5FuSIoFmurSvqJtX/hYwnQ6oogKYPYr1JMqmqEj/W
	2QmRwy4AKZZnbX4uRIWHw2S8pn5X/BmzUHhZvYCIJGIhzUn6V8oqonTqDvcxJe303HjZ2HwjXBR5b
	7yDSWbyPogUVJSqUyIgw2TFwmOvu2WadPwtyQZ90vuYo7fRVnEMNiLcsyYMkHInA6dkTPdc1mQVwo
	Yu0O0AF+e7+/F4F/a6WCKqv/VUIdY2UOdSVtlvBfqKzOwjrgTJ9Y4/hwVfzwAbdTZ6Q3zQJzfl3mA
	kighhYIueuQAvkInOiyQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xac0X-00000006Yko-19yv;
	Mon, 07 Dec 2026 16:56:09 +0000
Received: from mail-wr1-x435.google.com ([2a00:1450:4864:20::435])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xac0V-00000006YgW-0Vrn
	for linux-mediatek@lists.infradead.org;
	Mon, 07 Dec 2026 16:56:08 +0000
Received: by mail-wr1-x435.google.com with SMTP id ffacd0b85a97d-49412eb1474so1998887f8f.3
        for <linux-mediatek@lists.infradead.org>; Mon, 07 Dec 2026 08:56:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796662564; x=1797267364; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JZJElW6bvH9cCjsyi8m3eCHaB3fYKEyEB3VOmwogQQE=;
        b=tf7IIW7XLndVJVJTXkn7OXbw99nM6SR9RRu39EwMJX3POA6EBlhMWKEsUvpEchP5nF
         kKNBHg2UG7+lg1dskw1qYyGthR7wqATMXDbUZf6gzZBbkGQeTHvcm/7MoJtqOIqmERpr
         9OLBdrVf2XZLWHi+MgSfug5mW9ZFsicgzJcL+ooA8qYxj/g3NQPprpPXuEIDaHokyxkk
         0MSmG6fKM6CFPaJWRQbD/LWwS53j7xdL+2kjz06ZGCRZfDzytk/0G5wFITf4vgJaoeoY
         6RxS40flulKUxSG6cYayfiy20KHMrNcdlsfVmsJWruPs2G9Ro9LBGSKyI1+y/BtKdtfq
         9UPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796662564; x=1797267364;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JZJElW6bvH9cCjsyi8m3eCHaB3fYKEyEB3VOmwogQQE=;
        b=mVIo6NgiOwbVWy5QKehcUDARMZqKV3DsyZpBeLLtQOQEVa3D2SaH6Xk3uj5GJ05w7W
         mcHR7SB6aTNZWDgEkLc1/+BD7STLeRCxg5/PFkQNyLihh7J63FzXUIFHKnlC5BateuIh
         CKhB+eozAaHEJQG0iYKvT532KCnWhlwOikjHEGCSFyJMFh7OpGE8iTLhlFI/E8ICkC5l
         Z6tXjnXoMgeKCnnxNsrF+ykGHGMMg0JujEVBV0maiZKl4aPryLKOVWUSh1AVohb9gPRH
         mwxlAGuOE3bIpfnhifxDmkzewIFbp/S9fT195xNOzd6hwIRmtpjgoAxG/ySFATaP31t4
         kDiQ==
X-Forwarded-Encrypted: i=1; AL+hErEQy/mIgfeXBgSy1JwOojsT3EXyu69HL7TRfBj2jQTxLPZHmfaq0J8nKObG3/d7C7ll2ZToHjjmtEosbzvGXw==@lists.infradead.org
X-Gm-Message-State: AB4q+uE+W9vN9Jes7zfOyD1T93GCBvTERzHg+qaF+ixZwXJPuk4eIejI
	dWQUCKbc40g47b0LjPG63fQs0+9wbJJW879z6FExuR7VWB6u/MsbQ7BM
X-Gm-Gg: AZFdTZenjJBvAw9c+oB+4nO2KfxDuxjOsAQQZIo1dNvBo5G5+noTDIY+GFH2gGgDnQm
	yvxSEbA3MkrKWvtUKR4gTbwnTj9TUPY+xcuYbajf9FnNnTc6dg9G2fmHOO2YRAXhm4pa3+cK5rI
	YUDC0r2j8O32+B5K6r25v2X+RiO4J2bhdUVzIrjYdDP6Y2DIOX7pRiMNeIIYvNaII9x95pzIl0K
	JOurPGG5KHU+LrGub2n5zqCEVOLpKlmwuajIrf2eX8s1CasToYo/2mT9uAhT8yne5NAxpQDewUu
	FlffC6qp9RrvtkNVb2t6CZSR1lUTcsa+ObiRYt770ABoQ1ztz1DWpyphSTAMn5MtTLVGt8/yIsk
	UGI2PbxcarHwcZKVAi5k/AEtA+2gbR3f568PkFUO5MZ/a0Qd10X7LpB2iZHxhgvPMf49ZwRqM8F
	xMXepn5L+y7F60sYKT06SI8Au+4yzT93lOYz17X1Dv+JYb7NNbpBbYM6EEiCRKUClTRXYzRDkiX
	rwz6ggtXWIobsaI6KjZ7aXs3QhGQmPZzQl2zzmMaZiVUXu1ndjCoI/zpVL+K5xutFg6citQZNW+
	ywu/GIIMNJWD/R53tO1EYFfqHbY70+AVSwTSA432NioUDBHTs28XyVrp/HDwS8daApybuEaP
X-Received: by 2002:a05:6000:2997:20b0:49d:1ce3:1849 with SMTP id ffacd0b85a97d-4d1e974e4c6mr16105017f8f.21.1796662564199;
        Mon, 07 Dec 2026 08:56:04 -0800 (PST)
Received: from [192.168.1.100] ([2a00:1370:81aa:2314:e157:3256:2dc2:48fd])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1724ad3a5sm31884996f8f.9.2026.12.07.08.56.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 08:56:03 -0800 (PST)
From: Alexander Letuchiy <asalde.le1@gmail.com>
Date: Mon, 07 Dec 2026 19:55:50 +0300
Subject: [PATCH 02/19] clk: mediatek: clk-mux: Add ops for HWV muxes
 without FENC
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-clk-mt6895-v1-2-50b3bea13c96@gmail.com>
References: <20261207-clk-mt6895-v1-0-50b3bea13c96@gmail.com>
In-Reply-To: <20261207-clk-mt6895-v1-0-50b3bea13c96@gmail.com>
To: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, Lee Jones <lee@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-clk@vger.kernel.org, linux-mediatek@lists.infradead.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 mfd@lists.linux.dev, devicetree@vger.kernel.org
X-Mailer: b4 0.15.2
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_085607_442808_2D697161 
X-CRM114-Status: GOOD (  18.35  )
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

The MT6895 topckgen has muxes whose gate is voted through the hardware
voter, like on MT8196, but no FENC status to tell when the clock is
actually running.

Add mtk_mux_gate_hwv_clr_set_upd_ops for them. Enabling waits for DONE
and then for the pdn bit in the mux register to clear, which is the
real state of the gate, like the CON0 enable bit for the HWV PLLs; on
MT6895 it clears within 0.5 us of the write, and DONE is back after
about 2 us. Disabling is the same as for the FENC muxes.

Unlike the HWV PLL ops, enable does not poll the SET readback first:
the pdn bit is the real state and is checked last anyway. If another
master already keeps the mux running, pdn is already clear and enable
returns once DONE is set, before this vote may have been processed; no
register tells when it has been, and the vendor driver, which does poll
the readback, returns at the same point.

Unlike for the HWV PLLs, enable does not wait for the previous
transaction: on MT6895 a second vote written about 1 us into a running
one, for the same bit, another mux in the same register or another
register, always ended up in the requested state.

The new macro does not set CLK_SET_RATE_PARENT by default, like the
FENC variant: these muxes are fed from dividers of PLLs shared with the
rest of the SoC.

Signed-off-by: Alexander Letuchiy <asalde.le1@gmail.com>
---
 drivers/clk/mediatek/clk-mux.c | 35 +++++++++++++++++++++++++++++++++++
 drivers/clk/mediatek/clk-mux.h | 34 ++++++++++++++++++++++++++++++++++
 2 files changed, 69 insertions(+)

diff --git a/drivers/clk/mediatek/clk-mux.c b/drivers/clk/mediatek/clk-mux.c
index 5f4b07e7c757..5e322af4c000 100644
--- a/drivers/clk/mediatek/clk-mux.c
+++ b/drivers/clk/mediatek/clk-mux.c
@@ -20,6 +20,7 @@
 #include "clk-mux.h"
 
 #define MTK_WAIT_FENC_DONE_US	30
+#define MTK_WAIT_PDN_DONE_US	30
 
 struct mtk_clk_mux {
 	struct clk_hw hw;
@@ -144,6 +145,28 @@ static int mtk_clk_mux_hwv_fenc_enable(struct clk_hw *hw)
 	return ret;
 }
 
+static int mtk_clk_mux_hwv_enable(struct clk_hw *hw)
+{
+	struct mtk_clk_mux *mux = to_mtk_clk_mux(hw);
+	u32 val;
+	int ret;
+
+	regmap_write(mux->regmap_hwv, mux->data->hwv_set_ofs,
+		     BIT(mux->data->gate_shift));
+
+	ret = regmap_read_poll_timeout_atomic(mux->regmap_hwv,
+					      mux->data->hwv_sta_ofs, val,
+					      val & BIT(mux->data->gate_shift),
+					      0, MTK_WAIT_HWV_DONE_US);
+	if (ret)
+		return ret;
+
+	return regmap_read_poll_timeout_atomic(mux->regmap,
+					       mux->data->mux_ofs, val,
+					       !(val & BIT(mux->data->gate_shift)),
+					       1, MTK_WAIT_PDN_DONE_US);
+}
+
 static void mtk_clk_mux_hwv_disable(struct clk_hw *hw)
 {
 	struct mtk_clk_mux *mux = to_mtk_clk_mux(hw);
@@ -230,6 +253,8 @@ static bool mtk_clk_mux_uses_hwv(const struct clk_ops *ops)
 {
 	if (ops == &mtk_mux_gate_hwv_fenc_clr_set_upd_ops)
 		return true;
+	if (ops == &mtk_mux_gate_hwv_clr_set_upd_ops)
+		return true;
 
 	return false;
 }
@@ -271,6 +296,16 @@ const struct clk_ops mtk_mux_gate_hwv_fenc_clr_set_upd_ops = {
 };
 EXPORT_SYMBOL_GPL(mtk_mux_gate_hwv_fenc_clr_set_upd_ops);
 
+const struct clk_ops mtk_mux_gate_hwv_clr_set_upd_ops = {
+	.enable = mtk_clk_mux_hwv_enable,
+	.disable = mtk_clk_mux_hwv_disable,
+	.is_enabled = mtk_clk_mux_is_enabled,
+	.get_parent = mtk_clk_mux_get_parent,
+	.set_parent = mtk_clk_mux_set_parent_setclr_lock,
+	.determine_rate = mtk_clk_mux_determine_rate,
+};
+EXPORT_SYMBOL_GPL(mtk_mux_gate_hwv_clr_set_upd_ops);
+
 static struct clk_hw *mtk_clk_register_mux(struct device *dev,
 					   const struct mtk_mux *mux,
 					   struct regmap *regmap,
diff --git a/drivers/clk/mediatek/clk-mux.h b/drivers/clk/mediatek/clk-mux.h
index 1a9baf306b4a..53f5fdb2ae47 100644
--- a/drivers/clk/mediatek/clk-mux.h
+++ b/drivers/clk/mediatek/clk-mux.h
@@ -85,6 +85,7 @@ extern const struct clk_ops mtk_mux_clr_set_upd_ops;
 extern const struct clk_ops mtk_mux_gate_clr_set_upd_ops;
 extern const struct clk_ops mtk_mux_gate_fenc_clr_set_upd_ops;
 extern const struct clk_ops mtk_mux_gate_hwv_fenc_clr_set_upd_ops;
+extern const struct clk_ops mtk_mux_gate_hwv_clr_set_upd_ops;
 
 #define MUX_GATE_CLR_SET_UPD_FLAGS(_id, _name, _parents, _mux_ofs,	\
 			_mux_set_ofs, _mux_clr_ofs, _shift, _width,	\
@@ -168,6 +169,39 @@ extern const struct clk_ops mtk_mux_gate_hwv_fenc_clr_set_upd_ops;
 				_shift, _width, _gate, _upd_ofs, _upd,			\
 				_fenc_sta_mon_ofs, _fenc, 0)
 
+#define MUX_GATE_HWV_CLR_SET_UPD_FLAGS(_id, _name, _parents,				\
+				_mux_ofs, _mux_set_ofs, _mux_clr_ofs,			\
+				_hwv_sta_ofs, _hwv_set_ofs, _hwv_clr_ofs,		\
+				_shift, _width, _gate, _upd_ofs, _upd,			\
+				_flags) {						\
+			.id = _id,							\
+			.name = _name,							\
+			.mux_ofs = _mux_ofs,						\
+			.set_ofs = _mux_set_ofs,					\
+			.clr_ofs = _mux_clr_ofs,					\
+			.hwv_sta_ofs = _hwv_sta_ofs,					\
+			.hwv_set_ofs = _hwv_set_ofs,					\
+			.hwv_clr_ofs = _hwv_clr_ofs,					\
+			.upd_ofs = _upd_ofs,						\
+			.mux_shift = _shift,						\
+			.mux_width = _width,						\
+			.gate_shift = _gate,						\
+			.upd_shift = _upd,						\
+			.parent_names = _parents,					\
+			.num_parents = ARRAY_SIZE(_parents),				\
+			.flags =  _flags,						\
+			.ops = &mtk_mux_gate_hwv_clr_set_upd_ops,			\
+		}
+
+#define MUX_GATE_HWV_CLR_SET_UPD(_id, _name, _parents,					\
+				_mux_ofs, _mux_set_ofs, _mux_clr_ofs,			\
+				_hwv_sta_ofs, _hwv_set_ofs, _hwv_clr_ofs,		\
+				_shift, _width, _gate, _upd_ofs, _upd)			\
+			MUX_GATE_HWV_CLR_SET_UPD_FLAGS(_id, _name, _parents,		\
+				_mux_ofs, _mux_set_ofs, _mux_clr_ofs,			\
+				_hwv_sta_ofs, _hwv_set_ofs, _hwv_clr_ofs,		\
+				_shift, _width, _gate, _upd_ofs, _upd, 0)
+
 #define MUX_GATE_FENC_CLR_SET_UPD_FLAGS(_id, _name, _parents, _paridx,		\
 			_num_parents, _mux_ofs, _mux_set_ofs, _mux_clr_ofs,	\
 			_shift, _width, _gate, _upd_ofs, _upd,			\

-- 
2.56.1


