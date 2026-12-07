Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA6EA606A31C
	for <linux-mediatek@archiver.kernel.org>; Mon,  7 Dec 2026 21:42:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=SQuvA51z;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pACHQOCG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:Message-Id:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:From:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=W9IfXNLB3m+dEFu6ocMZ+yJVRf4y84326QtVhoQ9kOc=; b=SQuvA51zT+C/hJWMKak/h36maL
	DiC75G69xFfvE/vED5AKZM5PMMCJLFyIlQgn2Ajd2ZVNmZR4E9oGGbAhSiPAA5aClEgqUfbeJ7k5T
	OeHoFqkMS4z0fG+FRIi/+HEEyBSWMYAP9GJAB9eu1SAuvccXGkSWXBXO2LdzHkvH+XjgCp1nJGtpB
	LdXWsd5jlkhtqcIz1VcgyOC+O1Y6IJavD9EZ7mb1Kbr/EVH3GSW7anaZC1ny1bn2IYEoVdAO3DGAn
	pHzW9ql2MPKq93Fwe5B9L2cP/QArPpdSAxt9RhKHvnZOy4sB7SMJdUITGUcnIrICMnhbO3Elys6+6
	zDyFzeBQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xagTQ-00000007VSj-2HRW;
	Mon, 07 Dec 2026 21:42:16 +0000
Received: from mail-wm1-x329.google.com ([2a00:1450:4864:20::329])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xagTN-00000007VQJ-1HoZ
	for linux-mediatek@lists.infradead.org;
	Mon, 07 Dec 2026 21:42:15 +0000
Received: by mail-wm1-x329.google.com with SMTP id 5b1f17b1804b1-4bb702a7548so26091665e9.1
        for <linux-mediatek@lists.infradead.org>; Mon, 07 Dec 2026 13:42:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796679730; x=1797284530; darn=lists.infradead.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=W9IfXNLB3m+dEFu6ocMZ+yJVRf4y84326QtVhoQ9kOc=;
        b=pACHQOCGfoe9BZ9sFo23N4B+JRM0tSUA5EpgjRM6vbYhI7dYZL9zIvzSl/s65A9D9Q
         md5TEd90tQcMm0AvB0p142A5mixBCnF7cT0EbDqNN7y4N/3bm98V5bcJDEllSxjxPhGq
         ttw3c0TKAruLuFKktJ+c/yko41wiq0pZ1ITCijdCE1SgUF5vx6S+pPJi2x7v83uwIpBE
         dOyAjF5ssf6jRLQK0dw5seoEIBGzyRlvZ6k3esbeZZreDlagh92Ps2dhT08j8C94vyGj
         1Ug5aRgc/PtY9sv48XIezSkfK3KbfgUKP+b5GjGnaeHKqJwRR9Fan0cpBFePCBzlCvE/
         DHbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796679730; x=1797284530;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=W9IfXNLB3m+dEFu6ocMZ+yJVRf4y84326QtVhoQ9kOc=;
        b=lIGVE7+wJMFWR/xf8/o9n5+Ko6AowtTKlId9xfvGQZVUPCrCzhYLtEWRYGiR+54Ldq
         dOIWEMEm/KsmTzhLl7lUJJSI+Lo0orALw/8lF+cKMixFVngkcgM2gGfWek59Nfl6H0lp
         VtwZFoZ9YsrmguTMRG1osBW1iM0FoVaJB4/l/0NS4MGFHKZteNQomuo7RNcmjs2nvTwD
         0Cbb3sf9xyEHlOJbhr0A8baEpwS0TtgDtxpUE20FcdqfBLtpMEGQloEQiKMLmwTgQ+a7
         dlcIcepJ9TlYzNSXSa6l55NUfyRxUR5effGgXq3dFg9V5ALokUXbWD6koT1KYmfjorAf
         xErA==
X-Forwarded-Encrypted: i=1; AL+hErEs7w3DI2Dx69WRgnsbiNSTrm93N+pX50gXVr5JcqUvkHq6pINllNRCCQ2Q4ArRTo7A0d7Dsz9S9ghuv97uGQ==@lists.infradead.org
X-Gm-Message-State: APuU4Z9M65iWOorN3vmtSc/i93tRWsk9D54gcD0bR80wC2MQWugAX74Y
	DiufYSwndttmNrHYiTpGHBN10aPSusXrqvALySVyrU4EieaGo4WLqv0L
X-Gm-Gg: AZFdTZfcqqOsNArw62CQ5kAqI04WicdSUP0IycxcRpnTMK8tDofI7oIpgiGldqbaKCN
	TDyk5frRXHlJ+9VxAipLGz6A+n5Uk3Qh26jl6KykR+vdG1bYjLFwqM4yXuBzgwsB5yrj5AAyudd
	IxdvqkiWbIsE+i3zfRVJAuNkiBxQSTNN/YRlMOvNJzMV2J4p48b4UcoWg/I2wnasv2S7kC7OELI
	AGKLVm+7mUBJ8t1twvXUb7gO/+0pd9eBXNwbkK/g+ZG78bDhjyHRCqA6W2COuprkcgFt605YUNp
	s5eMi5NXAOzmy+WO7X9xyCdgzgIEIWCWaLclAtvLLbNZsHrarsNRSl29eqtSEAMVXzuMa/UmAEu
	QmuqjcY7TttNoblNhealDglhIWxO++sGdKgME0x/yXIxEC8Ua4KNLgVJuwakmuvlBfPdqII3luP
	RhwWlMVigqAOHG8idNPZVho+1rFl6uVZ2dRIbNB4EIB6h231szcXqYi5iJ0UMK0zMf4xMrMV0Ja
	5j50iL0q7XHgNVo8s8XSD1DKgBj6KxLdUXZG+3DDOiRx8Bx49Qz4UUrXniDbO2Bl7lFd0aG9QxC
	bOVZw5dbtwo0G7kbXQccvO4dApSQMMN9d60+jrrpuIhD6t3SAL1L9fdr+OtxnTVUuSbli2j0
X-Received: by 2002:a05:600c:4f84:b0:4bb:6752:8400 with SMTP id 5b1f17b1804b1-4bbeb8d0df0mr247441775e9.17.1796679730368;
        Mon, 07 Dec 2026 13:42:10 -0800 (PST)
Received: from [192.168.1.100] ([2a00:1370:81aa:2314:1396:2b87:c9e9:eea6])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc06c3b1easm19507385e9.10.2026.12.07.13.42.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 13:42:09 -0800 (PST)
From: Alexander Letuchiy <asalde.le1@gmail.com>
Date: Tue, 08 Dec 2026 00:42:04 +0300
Subject: [PATCH] clk: mediatek: Fix memory leak in mtk_clk_register_mux()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261208-clk-mtk-mux-leak-v1-1-9ae8484523f8@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDIwNz3eScbN3cEiAurdDNSU3M1rVMNDAyMjAwtTA3NVACaisoSk3LrAA
 bGR0L4ReXJmWlJpeAzFGqrQUAKKOZ3HQAAAA=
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
X-CRM114-CacheID: sfid-20261207_134213_383961_F60B00FF 
X-CRM114-Status: GOOD (  12.47  )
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When a mux uses the hardware voter ops but the hardware voter regmap is
missing (e.g. the "mediatek,hardware-voter" phandle is absent from the
device tree), mtk_clk_register_mux() returns an error without freeing
the mtk_clk_mux structure allocated earlier.

Free clk_mux on this error path.

Fixes: be8999925937 ("clk: mediatek: clk-mux: Add ops for mux gates with HW voter and FENC")
Cc: stable@vger.kernel.org
---
The same leak in mtk_clk_register_gate() is already fixed in
linux-next by commit 187ab4ed5c13 ("clk: mediatek: Fix memory leak in
mtk_clk_register_gate()"); this is the matching fix for muxes.

Build-tested only (arm64, W=1); the error path was not hit at runtime.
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


