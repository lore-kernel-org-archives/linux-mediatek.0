Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90860606A697
	for <linux-mediatek@archiver.kernel.org>; Mon, 21 Dec 2026 13:45:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=uGSvzLU5;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zY7FmFnG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=c1zs1nCd3sE8ky+sZqvJoeU3t8pHZipbZGObAQlV7oA=; b=uGSvzLU5vbhfqP
	K1+g+1NcoT2Bg0guy6CtkPc0Y+yr8yx61tbY344yeOV4fHxOshrua68gRZzDLbnLnRDkB0jfxkXzK
	1fgsAv76AtSjljXqhsAgmygBvXKbPOSSoZ0G81Cqp2q313d4MJvCQYorLqBRtK5sXPnqW0AHtcCDA
	Drg/xZ1Qr3k/EaqlHxFBVBZVeDdbwqxAcv+HGoasLlmALA5TuikFPKzLfH3bA8jdjK+zy98K+QzYl
	4cXY+9mOWr9x+PC6073N5McQ7f/w6sZPTuH9DoFzJpANq1ZOYIiSPS9wys+LHtqAKSmmVpMtD3pZP
	8nbrmlF5iUSNQNGoZd0w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfdha-00000008BST-0lLU;
	Mon, 21 Dec 2026 13:45:22 +0000
Received: from mail-dy1-x1333.google.com ([2607:f8b0:4864:20::1333])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfdhN-00000008B0D-1GVo
	for linux-mediatek@lists.infradead.org;
	Mon, 21 Dec 2026 13:45:10 +0000
Received: by mail-dy1-x1333.google.com with SMTP id 5a478bee46e88-33fb4680717so8965783eec.1
        for <linux-mediatek@lists.infradead.org>; Mon, 21 Dec 2026 05:45:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797860709; x=1798465509; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=c1zs1nCd3sE8ky+sZqvJoeU3t8pHZipbZGObAQlV7oA=;
        b=zY7FmFnGdRYsReqUGw+VtDJmbOcYT+4UU7pys5La39hpyHfEP46zcoCW4tiZih7jCH
         DPI3BrVltw763d2GbD10iFEX3YVhHuzy5e8ZpYUjeVvepS5OHCWSX/8eat5y/g2rspEy
         SNSY8iYDVc8MZVVt6+OBzLQBcjOnoQHbqx7u8rr/Q8ZWjJ5BjFbTQvmRE7nnSq/FxrFV
         xxjccA2kqXLoGzOgVKIx5ZNajuFCiQc64hiAq/i9R5n7JwcqA9YbOBbVlo9c7hbBzqhn
         olj/JfezeSTIkPLqgUJq3pul/SWcmCjDqxKRmRvkfplWVVrR28H/Syl1sLCR/NnGqkA5
         avFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797860709; x=1798465509;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=c1zs1nCd3sE8ky+sZqvJoeU3t8pHZipbZGObAQlV7oA=;
        b=i0QLiJ0A6wuKa5JUPlqYX5jLh42t63/HsC3PRMHvLc2DvMLITI6jTdCUxijzMBTmkJ
         c4v8aJp8hLe2Ycai6MWYWJWgKbFUY/rn3mFJGiRZixEdeX/PMnQTGgTBiurKuMsRwTHF
         zV+UKQ+o7VLtYCbV0FqS0CAs5YlyzmijIsrI/OLybLGr/D9HYLFP3i7nXPkwRqkNEyQd
         9Ci5PvGBAa5UodyxF0x4U4/S4AFlEycTlJvJmDxPIj2nwh4x/xzfAu0toOfmAsPmYly9
         AoHDsBuQFh4CMM5D32WhU1sdIHtMbtLkxFlbLR+i1eWbqmWcR7YlW94uzpdffGjdrBv4
         ZFDQ==
X-Forwarded-Encrypted: i=1; AL+hErH0ki8lBm0BnfV8FfQG+9RcsaX3axbbHJh9KVOqRGJyhe9nOfNf6EiESVbNhLsPu6jPeHYBMFmT6aMbts+T0w==@lists.infradead.org
X-Gm-Message-State: AB4q+uF8dI13hPXNLutASWlMXPpQqQX+IspKFSlOFqjHToEHu+UlBZfn
	WB7uO128rgDd0k+kYoPYQB6ag4fR3s1VKEgqEDwopfYEAMSAHHEI64xm
X-Gm-Gg: AZFdTZeyE338m/kP06qc0wbk/lGDDZMAxn4ayYSzpQWcqb8rM8J0vOYrkni7OvrTFNL
	YK2I5qf/QRFqi56xvcZtSEz+PUYllL1CNNY4lvcAPRnDA560JEgprohaLv75xNBoa5yQMY+T0n9
	DZc1aoO3DnBRlU9UnlzxgBK3nQuncmp/i0hne0VpbdyCENShE5CTeu+7VMoBO4m465vycZ71TE3
	EnGXIa2OD2OMMc5WbeiJWlGJZDTlL7Or+raPwAWoIKylOuOwzxRpqZdHRbM9LARxwx4B9aGSCsE
	MlJMcH4A2gKMs27SPqSYecxKarSII+isCijS4D7CCmNuJzYZCC8NSiYVXONEqq93p1wiyc5QXxd
	GJ9jnxzXkpRsZ1eO/lAgCxgN11L90F/PGsNqO/g6pBgQSLCX8tbpDP8uzHiHlV7LrXSfTbowLqT
	pRFNhFyi+IRtPnWOC990EWyHi74zPPJCBnT3G0sR4V//53NVLnoFCmS/jzj9vfsorTi6DUW/TK1
	rJhq2ER3GLaQwSPkI4eX/lFr2BtNkGPV1ba/ihGPdj+fg8r5WTotyPyr8xw5r3egTWDeeuDAC2N
	4xjzmbb9aJjCNTcDiZpZR5uW5I1MGVGe22b6/HfeY2rCGqQ3hsn0g6ATGAbN+p8=
X-Received: by 2002:a05:7300:2d06:b0:38a:bcd5:59d with SMTP id 5a478bee46e88-38abcd506acmr4861904eec.20.1797860708652;
        Mon, 21 Dec 2026 05:45:08 -0800 (PST)
Received: from buffalo-ssd.taila54753.ts.net ([2a09:bac1:3b00:a18::2ff:51])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a99fea477sm25041143eec.1.2026.12.21.05.45.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 05:45:08 -0800 (PST)
From: Akari Tsuyukusa <akkun11.open@gmail.com>
To: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Ryan Brue <ryanbrue.dev@gmail.com>,
	Akari Tsuyukusa <akkun11.open@gmail.com>,
	Chen-Yu Tsai <wenst@chromium.org>,
	Daniel Golle <daniel@makrotopia.org>,
	Jianhui Zhao <zhaojh329@gmail.com>,
	Ryder Lee <ryder.lee@kernel.org>,
	Sam Shih <sam.shih@mediatek.com>,
	Miles Chen <miles.chen@mediatek.com>,
	linux-clk@vger.kernel.org (open list:MEDIATEK CLOCK DRIVERS),
	linux-mediatek@lists.infradead.org (moderated list:MEDIATEK CLOCK DRIVERS),
	linux-kernel@vger.kernel.org (open list:ARM/Mediatek SoC support),
	linux-arm-kernel@lists.infradead.org (moderated list:ARM/Mediatek SoC support),
	devicetree@vger.kernel.org (open list:OPEN FIRMWARE AND FLATTENED DEVICE TREE BINDINGS)
Subject: [PATCH v2 12/18] clk: mediatek: Reserve missing MT2701 audsys clock IDs
Date: Mon, 21 Dec 2026 22:43:56 +0900
Message-ID: <20261221134402.3672780-13-akkun11.open@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221134402.3672780-1-akkun11.open@gmail.com>
References: <20261221134402.3672780-1-akkun11.open@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_054509_340937_F0AF339A 
X-CRM114-Status: UNSURE (   9.79  )
X-CRM114-Notice: Please train this message.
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

Migrating the MT2701 audsys clock driver to the common probe/remove
helpers stopped using CLK_AUD_NR for onecell data allocation, causing
out-of-bounds registrations due to missing dummy slots for
unimplemented CLK_AUD_ASRC11 and CLK_AUD_ASRC12 clock IDs.

Reserve their IDs with dummy clocks in the MT2701 audsys clock driver.

Fixes: 0f69a423c458 ("clk: mediatek: Switch to mtk_clk_simple_probe() where possible")
Signed-off-by: Akari Tsuyukusa <akkun11.open@gmail.com>
---
 drivers/clk/mediatek/clk-mt2701-aud.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/clk/mediatek/clk-mt2701-aud.c b/drivers/clk/mediatek/clk-mt2701-aud.c
index 533d35614661..54659bc2e3d6 100644
--- a/drivers/clk/mediatek/clk-mt2701-aud.c
+++ b/drivers/clk/mediatek/clk-mt2701-aud.c
@@ -82,6 +82,8 @@ static const struct mtk_gate audio_clks[] = {
 	GATE_AUDIO1(CLK_AUD_ASRCI2, "audio_asrci2", "asm_h_sel", 13),
 	GATE_AUDIO1(CLK_AUD_ASRCO1, "audio_asrco1", "asm_h_sel", 14),
 	GATE_AUDIO1(CLK_AUD_ASRCO2, "audio_asrco2", "asm_h_sel", 15),
+	GATE_DUMMY(CLK_AUD_ASRC11, "audio_asrc11_dummy"),
+	GATE_DUMMY(CLK_AUD_ASRC12, "audio_asrc12_dummy"),
 	GATE_DUMMY(CLK_AUD_HDMIRX, "audio_hdmirx_dummy"),
 	GATE_AUDIO1(CLK_AUD_INTDIR, "audio_intdir", "intdir_sel", 20),
 	GATE_AUDIO1(CLK_AUD_A1SYS, "audio_a1sys", "aud_mux1_sel", 21),
-- 
2.56.1


