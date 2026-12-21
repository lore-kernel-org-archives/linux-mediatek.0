Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E5F2606A337
	for <linux-mediatek@archiver.kernel.org>; Mon, 21 Dec 2026 13:45:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=EtBUdg2A;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lB24N5fa
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=cekF/wU1UGP0ju5+KYHRTHCmrH7OmOcFsfIgltoKlUY=; b=EtBUdg2AYAT+gE
	3/xMYMW2MkqKpaoFneQ2xa8Ys2LGG+1poYYMTfWWyKWgtpniqv5fip6pIYO6x3dYAF3uS7hjllDIN
	l5plBy9uBcsfeuqSyGDR+d342Rokd/VtvM+NBEQ8hoAOX2rb228AwyN9YSEJF8sfJqPlW98yAvst5
	X46Oy7qdxAUHOw2peZxPYH7jowgbnjD9SPK5XtNwm0R31xVCej2XN3A8XPv2eVgHxnKKsMfsc7+D5
	qCATGu63wOoIeHmvx/qZM9NL3St7ZZNmpSpyW9BEEEZdz6CXFZ1sd65zTHtTpi+I1o6m9XzGKn/Jj
	eSH1Ty+TBcA/co0W8JsA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfdi1-00000008Bxd-0bZL;
	Mon, 21 Dec 2026 13:45:49 +0000
Received: from mail-dy1-x132c.google.com ([2607:f8b0:4864:20::132c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfdhd-00000008BWv-1VqA
	for linux-mediatek@lists.infradead.org;
	Mon, 21 Dec 2026 13:45:33 +0000
Received: by mail-dy1-x132c.google.com with SMTP id 5a478bee46e88-38aa42d64daso2984170eec.0
        for <linux-mediatek@lists.infradead.org>; Mon, 21 Dec 2026 05:45:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797860725; x=1798465525; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cekF/wU1UGP0ju5+KYHRTHCmrH7OmOcFsfIgltoKlUY=;
        b=lB24N5faNS864e961/5OZV9yhHoD8v+lJ9TrB0/B+tfwSGg+1/0RuedJJ5ndc3vITP
         1WVRt+7Lw5BbTn2FZT8hgMJe5T6KrsFvomeES09LVo5bKITkGF8ib1yY1MgrDy07Yr6u
         4ajofLbG0askKsWb2/61HrGo+hxY5JwnwQAzdx3mnt4MMUAX2y1ERsQZVTYXrYITOz/O
         fL/NpWOVKlxeTOIgD54UIKzGJvK+AzyPuQmxWHwI8p7RFOdsrsBaf6nl5eKtiRcoSpI0
         z1PHmBgdkjUkzj+WCQFrgiDFaY0iTN274kP9V05FO92T/sCMFsCXxeuxl3mp1oKVeCzz
         +hqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797860725; x=1798465525;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cekF/wU1UGP0ju5+KYHRTHCmrH7OmOcFsfIgltoKlUY=;
        b=NCYZDQAvISPbnjY+Chd5qZuhBVih4VFJM2/7HZEZNsSgSqqtDNmQKoeKxzq0J2+kj1
         78H0LoZ2nB3YNC4KlF5ccb3WQBW/WBjt3WVvc1c6PWqP0WBLjXkkxaYfYX2xzoaSGbSP
         RXMB+emBJBYvXG9RsAKPyTxbz74mbuWMIgx/njXRwsnaP/FJVTx83mN48X+uZio4eRb3
         FipJRYdC7/SuuWtZ2UhGd3XrhkK0a/O4zoTftf+S6vR/9Ce0FDCLAZZvUHuPBd8rFehe
         4qtvWXuKYsnGpHbFzaL4NyIq2t9P5BcG8CX4HpSzuVluoOaNrQZfEq1LxFuctVF5GMiP
         W4Ag==
X-Forwarded-Encrypted: i=1; AL+hErG9aUcsOZQDY7R2TE2b7Nb+VxUF9vnx6FxiFlBZBrsmmL31e+Xt919ZEmUhc18Na33nq+njFWLTLtg45m+sJQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uGiiEYDB46VqBNo44+7VimgyA85zRp9Zfybc13m417+5rWDOExy
	QegK1djndj952mIL6nDHUl+998sbCJnpNbij3V6tyi52uMGFpf7qAk+Z
X-Gm-Gg: AZFdTZetqiISsMdRMT63rYIV15itOwle9O39zYDGvGmBAQxfqWo42xrc6cyjlVbGFoW
	FobW4KpSf+JevWf0C8UJLFXVeQey+tnm+ACTjBQawltn9yKEX0A/LE0EqwMz+wBQAb6wKg2IR7l
	CZct1r3xFMa4R7zwtM/8RCDbPf/jABERA09H8I6Ew4cg2B9b0+x1KZtguVR79NZlmtwicUcmvf4
	uIzfNd9cXLAj0/6WieftI+9B10G7JfpaNXeruIACRp3PrzTGrl+hPLLZfgrG7f9zzZMCE+/qVRH
	jRZ5ZFmGM+uk2gMeYbWr/HrtX8EE2bIgSfGAAeUqTb74dWdIuqBmODCALfKfNoczS7IjOpOMG9f
	90JuPo0nSham7HbJoCkJe/aP4EvM8BtJpugfoAMF9LS/+Ati3xde7ny4IM8xar1yUTMfudIT10Y
	Z4MfZ2vjAdvfDAcIu+QTDgsapIGZqjRpc5VoAFu0XBXCq6o5q0AzXlHGFqcLkT6S/Z2n/5E1vpq
	BQeZo5EZJoFlfuTWYIv1b3mXMZ9FKEODOScwodm1Cw+qI1xPRA0/x065EaEIePIxc1IvbGT96Bc
	9qHhU8C4oTKCR6vNZDc0ymSo4VRymzGwEM3maEm+K7Sh7rDUEO/DeKcllKPVejM=
X-Received: by 2002:a05:7300:3244:b0:38a:474c:f84c with SMTP id 5a478bee46e88-38a9d0b3032mr10171968eec.30.1797860724509;
        Mon, 21 Dec 2026 05:45:24 -0800 (PST)
Received: from buffalo-ssd.taila54753.ts.net ([2a09:bac1:3b00:a18::2ff:51])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a99fea477sm25041143eec.1.2026.12.21.05.45.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 05:45:24 -0800 (PST)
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
Subject: [PATCH v2 16/18] clk: mediatek: Fix MT8135 onecell IDs after common probe migration
Date: Mon, 21 Dec 2026 22:44:00 +0900
Message-ID: <20261221134402.3672780-17-akkun11.open@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221134402.3672780-1-akkun11.open@gmail.com>
References: <20261221134402.3672780-1-akkun11.open@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_054525_427744_399AB698 
X-CRM114-Status: GOOD (  10.24  )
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

Migrating the MT8135 apmixedsys clock driver to the common
probe/remove helpers stopped using CLK_*_NR for onecell data
allocation, causing an out-of-bounds registration due to a missing
dummy slot for ID 0.

Add the missing dummy slot so all clock IDs stay within bounds.

Fixes: 3dba20de43a0 ("clk: mediatek: mt8135-apmixedsys: Switch to common probe/remove helpers")
Signed-off-by: Akari Tsuyukusa <akkun11.open@gmail.com>
---
 drivers/clk/mediatek/clk-mt8135-apmixedsys.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/clk/mediatek/clk-mt8135-apmixedsys.c b/drivers/clk/mediatek/clk-mt8135-apmixedsys.c
index fe868417de48..2de7ed9b1510 100644
--- a/drivers/clk/mediatek/clk-mt8135-apmixedsys.c
+++ b/drivers/clk/mediatek/clk-mt8135-apmixedsys.c
@@ -11,6 +11,7 @@
 #include <linux/of.h>
 #include <linux/platform_device.h>
 
+#include "clk-gate.h"
 #include "clk-mtk.h"
 #include "clk-pll.h"
 
@@ -47,7 +48,13 @@ static const struct mtk_pll_data plls[] = {
 	PLL(CLK_APMIXED_VDECPLL, "vdecpll", 0x304, 0x31c, 0x80000000, 0, 21, 0x2b0, 6, 0x0, 0x308, 0),
 };
 
+static const struct mtk_gate apmixed_clks[] = {
+	GATE_DUMMY(CLK_DUMMY, "apmixed_dummy"),
+};
+
 static const struct mtk_clk_desc apmixed_desc = {
+	.clks = apmixed_clks,
+	.num_clks = ARRAY_SIZE(apmixed_clks),
 	.plls = plls,
 	.num_plls = ARRAY_SIZE(plls),
 };
-- 
2.56.1


