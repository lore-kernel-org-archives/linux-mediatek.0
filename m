Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9800606A31A
	for <linux-mediatek@archiver.kernel.org>; Mon, 21 Dec 2026 13:45:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=yqE4hx8l;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b39fb7aA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=6OkpS890DzaoYGkedhlCvi7l3czPLNUwE4jWD17AV+s=; b=yqE4hx8lBPcWq5
	HyUHLkiRfu4a3nUs2NtKaPpSwzw4p+Y/7EFkP8CzDnWXuXGSIMPLQe+TuVal2vxFekFd0+6F3H3U7
	YCr+pP55j89TTsy3s5HUs/3pbTW3kKwEFf8C1BCq9JikPQwUJXB+VUlzljoVL/uEvVzUnv5HCAHG0
	HsORR+HtfoTubZwjU6wWKjfZXeF9WhhAoSw7DDeEoKAIgs5wsojr0Dmj6Vm1IhCd2NFk6UNUx0TcQ
	3pUYMrQmKqiHImk4TazoRio3LOPh1spI4z/0HFyhHc6X+VsUlbet4cwnpSt+Ur06obCfSqKOiY2E8
	8TekROPQwIkjrYoJrfqQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfdiB-00000008CBB-0zho;
	Mon, 21 Dec 2026 13:45:59 +0000
Received: from mail-dl1-x1233.google.com ([2607:f8b0:4864:20::1233])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfdhh-00000008Bcy-3jYh
	for linux-mediatek@lists.infradead.org;
	Mon, 21 Dec 2026 13:45:38 +0000
Received: by mail-dl1-x1233.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so5458204c88.1
        for <linux-mediatek@lists.infradead.org>; Mon, 21 Dec 2026 05:45:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797860729; x=1798465529; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6OkpS890DzaoYGkedhlCvi7l3czPLNUwE4jWD17AV+s=;
        b=b39fb7aAItEBzUijDd406N8t9avF6/DaLJPWhREsuSBYzT+i+nxCmcCjHzhLHa8P+8
         LTKCrAsKnfkwOSUltVaM/ZH7VIQUgi8mre+sqfvezUAvri1oBJLqlgwmbCpb1Sv6HQqS
         LaztXp50RJ0nJCaYOU5UyrB8AyHEdl2CG0Z1a2LlGMdEGJoVOnLy6tB5ZW6FNsANDZxt
         w2QtyHe9n5lp7A3s5Lbc0LbVF/zVptrHd8TG/vY/gC7o0m8bc4d29qm3ZCFP6rEcXKVk
         eDTf2GSTxJc02L0z4U76q4Ew7vDbKuRtChI/gQ/OgJq0Fa2J78KWN3l+vWOaMDWyQ9Jw
         XqHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797860729; x=1798465529;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6OkpS890DzaoYGkedhlCvi7l3czPLNUwE4jWD17AV+s=;
        b=k/K+chI4h5yodceeyRBY7Mm3qiw0Ar5Q5QFcgMM6eq6WgUhNvPelFxnANXForkbuHD
         Uu78QqwQhbxmocN3Po4Rt6FUvBAoviRTYcsv+6a0I8q8WXbNXZfQArSpxIJAZh9/b43k
         /TvLhn+d2yc5IAKwLsnqESxSn3imVgWNS92kcSdqvXDkhFy/9zK/qlW8yqSb6BaCwPsh
         E75UjQK2qtBc3+gCi19LDvvpiBjOj7fRF01qkfGPUIMsu6jL3a/4K0E5xzpa9AxLN4zd
         TlzSSDqq5HwEbZnVR1ihwCf5Uu+KfJEv0wj2hPaPPGyONwmSWghjAOn7Zhx4nW/hOIOw
         WD7Q==
X-Forwarded-Encrypted: i=1; AL+hErFDyFcXa0dhbHTPk+fOdWuyqFCU2WdZxcXKXQiQfAMrmwzrSnh5IKGQg5CaxxfjM2fkFppANi6bjrcZlmoVwQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uHEdWEnTvmZ28WPiGN0+p69z7CzMPqoDRHXI4lrL+ftl+d06dbk
	AVhqZDmDvAQSpI7IbWwMDm7bEbBc6pWMRPyAvD9DFC7KZ7WSxuUqWREbXpAs/Q==
X-Gm-Gg: AZFdTZff3aEE1aZGnUPBZcx+56QlTV6KwSwa8awofmLWtFh6lke4lZXQNhCC9ml6+7G
	d8Cf/NpKgBJQ+Fig34q7Z8eyCpKmeZHnZmY/V/Y7M+i5iLWyp+60T3sOZ0yh6W+uehiRDUF5wlO
	yb3hezBcVDK1npJvXC9l+2cLpX5z1yS2dVYMiLD8+HQ6XcVH9BjV4rUI9feK5GeKdTvOTs6XueP
	xMysPPiAJ+SDDO60869zkdUaB/hNy3/0jmLWAeDUavd5tpgHsgaYrch5VvzfDMgSpg1T9zcciXD
	Y2Vk8LLvMDA+T+orHvJcmpLF6JvlfEccmtRX6Ok1mLrdCtMTxxs1SaLYznhtKLkPLqdLal6DKaj
	MN13vkmKW/fjxoZKMhTzqbNefS9lpgtyrCyieteaupjK3O0QwsTmxCRpr2Aket/ySMZVA+nV0mb
	GX5aaHPB/tBr+Me5yZhytYTJwW9LN/wjnSUSm9e2p1fIhWUHx4JFsdDh+YBUHeESFVViDTrn42l
	Wp34EmcF61YgBk10vX6YnZ0G1zWRNmvS/UP2DL7AEH9w51XLvWcjxehwkXvEfbX3txLPT1ODNia
	FHxW33YWQ96DFCMwvyxJ2aFB/r60zjojjzKqbw1hBmTG62aXy6SxjjJZtgwypC8=
X-Received: by 2002:a05:7301:2f8a:b0:38a:3cd6:10ee with SMTP id 5a478bee46e88-38a99fedb33mr10078289eec.4.1797860728694;
        Mon, 21 Dec 2026 05:45:28 -0800 (PST)
Received: from buffalo-ssd.taila54753.ts.net ([2a09:bac1:3b00:a18::2ff:51])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a99fea477sm25041143eec.1.2026.12.21.05.45.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 05:45:28 -0800 (PST)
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
Subject: [PATCH v2 17/18] clk: mediatek: Fix MT8173 onecell IDs after common probe migration
Date: Mon, 21 Dec 2026 22:44:01 +0900
Message-ID: <20261221134402.3672780-18-akkun11.open@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221134402.3672780-1-akkun11.open@gmail.com>
References: <20261221134402.3672780-1-akkun11.open@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_054529_983424_1A518610 
X-CRM114-Status: UNSURE (   9.63  )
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

Migrating the MT8173 infracfg clock driver to the common probe/remove
helpers stopped using CLK_*_NR for onecell data allocation, causing
a out-of-bounds registration due to an missing dummy slot for ID 0.

Add the missing dummy slot so all clock IDs stay within bounds.

Fixes: 8c9dacbf42f1 ("clk: mediatek: mt8173-infracfg: Switch to common probe/remove helpers")
Signed-off-by: Akari Tsuyukusa <akkun11.open@gmail.com>
Tested-by: Ryan Brue <ryanbrue.dev@gmail.com> # MT8173, amazon-suez
---
 drivers/clk/mediatek/clk-mt8173-infracfg.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/clk/mediatek/clk-mt8173-infracfg.c b/drivers/clk/mediatek/clk-mt8173-infracfg.c
index fdd994736e83..2feba32da252 100644
--- a/drivers/clk/mediatek/clk-mt8173-infracfg.c
+++ b/drivers/clk/mediatek/clk-mt8173-infracfg.c
@@ -47,6 +47,7 @@ static const struct mtk_fixed_factor infra_divs[] = {
 };
 
 static const struct mtk_gate infra_gates[] = {
+	GATE_DUMMY(CLK_DUMMY, "infra_dummy"),
 	GATE_ICG(CLK_INFRA_DBGCLK, "infra_dbgclk", "axi_sel", 0),
 	GATE_ICG(CLK_INFRA_SMI, "infra_smi", "mm_sel", 1),
 	GATE_ICG(CLK_INFRA_AUDIO, "infra_audio", "aud_intbus_sel", 5),
-- 
2.56.1


