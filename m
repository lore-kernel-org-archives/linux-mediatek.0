Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D432D606A31C
	for <linux-mediatek@archiver.kernel.org>; Mon,  7 Dec 2026 21:48:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=iokfxBHC;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sz5ephEN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:Message-Id:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:From:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=39jF48mh66FpMc99MdK0wITGmtU2QGG81ENFjZRUDms=; b=iokfxBHC87Hezs6XGx32dk/vEV
	A6AE0CfxpfBtZmBd+mBhnCmJC4ylZArvFYC1+g6+oRP3rskB6Nq67ZvukWpxhL5i/L33yq4BcUU8j
	JrGoFNQxHZQbpWpPsnFSy2WBiD4ni0/s6AkU12+r00XY26EZKmtVJt4Kv9W++GXkXefkmDe1+nmTH
	qbUrOGaKWcoN+K8cCJg9KJzt7d4Tzgfcyk2lR/beJauFDCu+V+zShjscw19mo/q6Y29E1WtaHA6GT
	v4DaEv9llZTM/jyL8kKBoIcCIC6IOwgUG1N1/VR5xwZd5uMie/QqQqWCpbppOK5P41QftkSX4pGL8
	2zIadJpQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xagZ9-00000007WSE-2Ggt;
	Mon, 07 Dec 2026 21:48:11 +0000
Received: from mail-wr1-x436.google.com ([2a00:1450:4864:20::436])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xagZ4-00000007WOE-2WqJ
	for linux-mediatek@lists.infradead.org;
	Mon, 07 Dec 2026 21:48:08 +0000
Received: by mail-wr1-x436.google.com with SMTP id ffacd0b85a97d-48dee593f18so3989537f8f.3
        for <linux-mediatek@lists.infradead.org>; Mon, 07 Dec 2026 13:48:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796680084; x=1797284884; darn=lists.infradead.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=39jF48mh66FpMc99MdK0wITGmtU2QGG81ENFjZRUDms=;
        b=sz5ephENjFIA1vSrYb72zHaEicZVmfSae2mJ+ILkgeDius2OQW35+T7Fl2khoGHjZ8
         M5BJz9XZ1q6+OkYI0p/lhztrOpBcH+oJWuSfr1qgGJTt/Nn/KcSjY2yMbSiPmeWoyB2k
         nRTLaxLNOudp69az8WJvXZO5geyE7buOi6LYiXz0HDb3Q7aXaD581ZRC5RcvvMQ5zcuk
         xTpDHX/J488HnJlJsyL5lGFCjhfeHs2Y1klkPCwOV/1k16TWHw+CGqPnau1p1EZgQkE5
         h5Mn0J/kgnLEpBtu32dYHIVSxPQiJxzpVyr0KTISdQmKPuOuesF5p+U7u3tKBJHLjAFR
         Xy7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796680084; x=1797284884;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=39jF48mh66FpMc99MdK0wITGmtU2QGG81ENFjZRUDms=;
        b=ycy1eujBzwLLfs4/JqEhkLdzuMCDiKlzVnAeuWF30i0mVbTXVK3qb8Ixk0eEJZPBnR
         qhC1MEhiZxTS0mATYzTo/eu8jScEdlOtMq1TIwJg0FGWUlcw/OudtHAu+9qi6Zb9cKlU
         Xgg+GKPT6c8nKZGIQavE25WDc3bdD5K8ezF6ycpVivg6wtpG1BQvXfmsqxOysZ2C6dQ2
         9PI2coRzHILsrvXMRYd6ZoqrjxzNzirRa8IbwsnGUfB8YyskkdmSx7DnLIHKMSc8FgX/
         wdqsZfnJEmFeUGFZHrMsMaO1RXnZln4FqjCRSuh0qPhUnTmaehk1k+6XH+HfxFseMp7E
         eGyQ==
X-Forwarded-Encrypted: i=1; AL+hErEi5nf9CkxkbI42hjgcvyQi652K5r1blAleYobzWJEIBUs/rl8DBq7DcN1ns2Mh+w/5lkloW6E0c1E5wVlFvw==@lists.infradead.org
X-Gm-Message-State: AB4q+uG5I/ejVAgnRyyXODHzbfM1R5SyQY4EdKn0Lae9wsn4vgswGGg5
	+6/6/RMCJRr7g+LAAvZmnxD8eIl0xpB+djIXWb25d/nMeMtisiU3Px//
X-Gm-Gg: AZFdTZflLFLl/9+KsXl+o+1aB8T93J9i6aazNlwJNpSsjcZyb41g6oRwb7NgqM1n6Gr
	XbAtWvR0ONUSillSOvCVq3r/4/tVB3dKDQ+WzBAzn9ZuNNawYz+1T6gC0BgFL6zaMSC5bI+fvZl
	aPmhwd7BfQ+SJax5oLoSvypNxoe86pqw2VuIbukw65R6RGHCpYDlA5uC9hG3tzMNRMnchxZs1/a
	L5C9esEwJYCtGNVvOCVgQiOsXAYhgqsse2EiogTMA71mt3iwoeSBGB1VDLhnT5/ZqWneronW+p3
	mLAIsiJS7d3TyD6MbMRfGXClMS+gXkzLXJnDTzOtX//G4jNsLHhWAEY5Q/IAOpwRM9wyjXFyk3j
	Y8Ge9ICwJcdek4tPL95iknwDJ+z25LXUvvzSuN179yytigofe8gcEIrmba4HAUeNtjWTr/f8LMn
	8wsKCHbvQIgTrGFT9767rScLT8hzs6nQGj9srG4kANxoRxiVU9EKouMwAKsN4XJTJjrSoYri86b
	v/spBnKkkgx7FDCEj3aOPGdctW6qY1Welc31YVOsfknT5zeYFEYmQaXsVJkzJWxZ5D8nhH6H0nJ
	TyLo5WmhGQv3p8ChUm0UWMAqggoKZffn/EGLRwjLhC1dapdhhauA7IgJvG2ZhrIztatRHEGFcg=
	=
X-Received: by 2002:a5d:6f1b:0:b0:4a9:760f:1832 with SMTP id ffacd0b85a97d-4d1ec16d4abmr23251802f8f.45.1796680083670;
        Mon, 07 Dec 2026 13:48:03 -0800 (PST)
Received: from [192.168.1.100] ([2a00:1370:81aa:2314:1396:2b87:c9e9:eea6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1724ace05sm29207381f8f.12.2026.12.07.13.47.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 13:48:03 -0800 (PST)
From: Alexander Letuchiy <asalde.le1@gmail.com>
Date: Tue, 08 Dec 2026 00:47:57 +0300
Subject: [PATCH v2] clk: mediatek: Fix memory leak in
 mtk_clk_register_mux()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261208-clk-mtk-mux-leak-v2-1-94586f36f797@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/2WNzQ6CMBCEX4Xs2Zp2BamcfA/DodYFVv5MCwRDe
 HcLxpOHOXzJzDcLeHJMHrJoAUcTe+67AHiIwFamK0nwIzCgxLNCmQrb1KIdQsZZNGRqcTESUcp
 Ep4mEMHs5Knjelbf8y368P8kOm2drVOyH3r33z0ltvZ9e/+snJVT4IB3rOMFToa9la7g52r6Ff
 F3XD8xvEETCAAAA
X-Change-ID: 20261207-clk-mtk-mux-leak-9a0220058750
To: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 Laura Nao <laura.nao@collabora.com>, Chen-Yu Tsai <wenst@chromium.org>, 
 =?utf-8?q?N=C3=ADcolas_F=2E_R=2E_A=2E_Prado?= <nfraprado@collabora.com>
Cc: linux-clk@vger.kernel.org, linux-mediatek@lists.infradead.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 stable@vger.kernel.org
X-Mailer: b4 0.15.2
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_134806_687021_275C9378 
X-CRM114-Status: GOOD (  13.60  )
X-Spam-Score: -0.8 (/)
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
X-Spam-Status: No, score=-15.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FORGED_GMAIL_RCVD,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When a mux uses the hardware voter ops but the hardware voter regmap is
missing (e.g. the "mediatek,hardware-voter" phandle is absent from the
device tree), mtk_clk_register_mux() returns an error without freeing
the mtk_clk_mux structure allocated earlier.

Free clk_mux on this error path.

Fixes: be8999925937 ("clk: mediatek: clk-mux: Add ops for mux gates with HW voter and FENC")
Cc: stable@vger.kernel.org
Signed-off-by: Alexander Letuchiy <asalde.le1@gmail.com>
---
The same leak in mtk_clk_register_gate() is already fixed in
linux-next by commit 187ab4ed5c13 ("clk: mediatek: Fix memory leak in
mtk_clk_register_gate()"); this is the matching fix for muxes.

Build-tested only (arm64, W=1); the error path was not hit at runtime.
---
Changes in v2:
- Add the missing Signed-off-by (sorry for that).
- Link to v1: https://patch.msgid.link/20261208-clk-mtk-mux-leak-v1-1-9ae8484523f8@gmail.com
---
 drivers/clk/mediatek/clk-mux.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/clk/mediatek/clk-mux.c b/drivers/clk/mediatek/clk-mux.c
index 5f4b07e7c757..d4c23a8ec510 100644
--- a/drivers/clk/mediatek/clk-mux.c
+++ b/drivers/clk/mediatek/clk-mux.c
@@ -290,10 +290,12 @@ static struct clk_hw *mtk_clk_register_mux(struct device *dev,
 	init.parent_names = mux->parent_names;
 	init.num_parents = mux->num_parents;
 	init.ops = mux->ops;
-	if (mtk_clk_mux_uses_hwv(init.ops) && !regmap_hwv)
+	if (mtk_clk_mux_uses_hwv(init.ops) && !regmap_hwv) {
+		kfree(clk_mux);
 		return dev_err_ptr_probe(
 			dev, -ENXIO,
 			"regmap not found for hardware voter clocks\n");
+	}
 
 	clk_mux->regmap = regmap;
 	clk_mux->regmap_hwv = regmap_hwv;

---
base-commit: 29beb21c21ada7207692b2d69fc58dcd15dab6e9
change-id: 20261207-clk-mtk-mux-leak-9a0220058750

Best regards,
--  
Alexander Letuchiy <asalde.le1@gmail.com>


