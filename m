Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD77A606A323
	for <linux-mediatek@archiver.kernel.org>; Sun, 29 Nov 2026 01:52:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2MShdGCq;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l07rBY8B
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=efcsUJs10pKd7xBb4Vhm70nkt2vvo1YdPKexwxObP34=; b=2MShdGCqDMBZDD
	lQSyVAFRRlpWg4sSSjLjHE3EvDGphYg46vMOrw2qeHYym0afFuY60r/5P5pVPu5QkHNXXL2yyAAGx
	QrGwe2nTAc0rtDnv/jpHuwBPKLvCg/AXMk5/VC+78brf/Eq/NZpxGGdZS1e8rtBJAy5CkcUwHcA54
	OerHa1Q/9hW5Cfb4uDdrlJBfdEz/Goc48MjZd9eV6YYyKeY8ErZMmo+i7B0dF+SUDkRARrs10EehH
	nW885qCAuvTpJgGsb2OUIYGD9xgdZstD93n74lmMWBSfneBO3sjZp6bTMKW5QdccX4zF/evxS+62H
	6YsPH68MVCUDbYrHv9pw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXU5W-00000001TN9-1qjh;
	Sun, 29 Nov 2026 01:52:22 +0000
Received: from mail-dl1-x1230.google.com ([2607:f8b0:4864:20::1230])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXU2R-00000001RIg-1bFd
	for linux-mediatek@lists.infradead.org;
	Sun, 29 Nov 2026 01:49:19 +0000
Received: by mail-dl1-x1230.google.com with SMTP id a92af1059eb24-1b546061d58so1062371c88.1
        for <linux-mediatek@lists.infradead.org>; Sat, 28 Nov 2026 17:49:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795916950; x=1796521750; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=efcsUJs10pKd7xBb4Vhm70nkt2vvo1YdPKexwxObP34=;
        b=l07rBY8BiWYO/JihGec5uyNA7O7CvPJF1tuApmsp/Hbg12GvmbWHIMrCTgsYFi9DJa
         ZGqZ16R8mGG1i3dABA9YQEzsqOaZKt4ZnqlqcOixhcLamS7Odoh3v2MC/0fq1vlgtn9S
         cDv6aehlyiatxCS1wFol4cZ+/1qH+FSTYB4OsJjhLDBm7nKU1EUjmzvwiQChV7YVD7LC
         DQYHwgMzNgHbk+gnQ9m8KrdkIbLrP8fRU2lZ4321mypNaE90wuqCIQrTzZlo0czfy946
         yE/XZw/rm9r7OxCVAT+ThJBUi8lBTI/ZXihtkbEjfEMDtZZAXnxN71jCyACTfgOeNu3r
         HTnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795916950; x=1796521750;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=efcsUJs10pKd7xBb4Vhm70nkt2vvo1YdPKexwxObP34=;
        b=U970KGo5kmqG1XM6fHtTViFbuL+9YoTjrdl1sFCSIMlu8Qiu0nGeRvvSGtqc3M24D5
         10RecOxts53EuaaBdoL9VdIfpFvOUy8yu8cjZa12WThJyEy/bc/YcxYrl1o+Mpk5sYRH
         O0lULdHGAVGz0pZ6iCUMyDcxzdLW6BiEO7gxm934OABBE3lwNepeaetKJ/0sQ7shR3jw
         ChIAVQ51byfjeCz/YQP3LVWzh375qi0IWWt5MpHWTWsyLyIafDMern/8MHb5xLyij4J6
         0xFePScTXjN9Ssft378ebbhiYK6vIU9vitXhXkqskP8BvZGL1wGj9iPOdTalfsLX2yb1
         7jCQ==
X-Forwarded-Encrypted: i=1; AL+hErFx+LKHHlkEs3lK4yseq6MCk91Vx+p4CVAVV4iiwhdu8+VBPSR4iL/C6T8W2g36Deqb1AGdAqdAAA0s7t2Ehg==@lists.infradead.org
X-Gm-Message-State: APuU4Z9t+JFNUYu8kGMRSmI5ufWGVN9J8mrP9RCzdhBj596/AqzmZrl9
	bRnLX51wP/HROKj1Pzwbm5AK5nzr9cVipcxJ4N0nD0zvQH+rom5l/CSv
X-Gm-Gg: AZFdTZfLN+aaIqvkO0uweILUvdMpBAyBS7FdJ/hCH6WES93ROfrSg2JBX3X/1jI3cc8
	XdrMhnOX6D37sVOZufuAtprGTfdoi/37zf4iZM5M9Vs7/TXENMKhUWr28toi6LfiwxbIxHKr8Xa
	SneztNlmsGHWHc7rzkT2sbOoovOoxg3l7zgccyyRgPu2h+yzymllTieV2amiMpPKvqEbOfrTq+X
	DkVY1Tx0DyjE1Ia7UbXJXyoO5tMjnt5cJjC9iTl8PF6+WMGa1ILvyl+WLXIvIgl8qEZDvSZimhc
	ULNaxjQvzIF5lgzVJ65MFtORRzQX1rl4ZQw36/oZcUkQEj/DhoukXLgMb8w+Nbi0ZjVtAcG81AD
	1pEI6O5dhpGE6qMEMXvsdkb1cnzZb/f/MtLgmp+c5da7tmX2ZLRILI96evqvBnaseRYG7S8Plsu
	hT9/OnVlZ9CiB/rHjasUaHHFJeyC/Vk9fyVMGkglFZ+kWTXAPrfG0DBx7/aoeqAafR8LGHWRyiF
	TkrcI8auCErVPmv7Grc9z+/zgo6bgcHElFTU4gMtssH3lY1jIEKnDrp6OJwHRv6O/jRiO8NvP7n
	PG29djzUk/NmGM4e/K5BFfPHSKEAFjXty5Vq5s6jHg==
X-Received: by 2002:a05:7301:418a:b0:381:3b6:6c3d with SMTP id 5a478bee46e88-38571417ca8mr44317113eec.35.1795916950430;
        Sat, 28 Nov 2026 17:49:10 -0800 (PST)
Received: from buffalo-ssd.taila54753.ts.net ([2a09:bac1:3b40:a18::2ff:66])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm107620417eec.11.2026.11.28.17.49.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 17:49:10 -0800 (PST)
From: Akari Tsuyukusa <akkun11.open@gmail.com>
To: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Akari Tsuyukusa <akkun11.open@gmail.com>,
	Chen-Yu Tsai <wenst@chromium.org>,
	Miles Chen <miles.chen@mediatek.com>,
	linux-clk@vger.kernel.org (open list:MEDIATEK CLOCK DRIVERS),
	linux-mediatek@lists.infradead.org (moderated list:MEDIATEK CLOCK DRIVERS),
	linux-kernel@vger.kernel.org (open list:ARM/Mediatek SoC support),
	linux-arm-kernel@lists.infradead.org (moderated list:ARM/Mediatek SoC support),
	devicetree@vger.kernel.org (open list:OPEN FIRMWARE AND FLATTENED DEVICE TREE BINDINGS)
Subject: [PATCH linux-next 33/33] dt-bindings: clock: mt8516: Drop unused _NR macros
Date: Sun, 29 Nov 2026 10:47:45 +0900
Message-ID: <20261129014745.3375923-34-akkun11.open@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261129014745.3375923-1-akkun11.open@gmail.com>
References: <20261129014745.3375923-1-akkun11.open@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261128_174911_430591_CBD5E46F 
X-CRM114-Status: UNSURE (   8.34  )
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Remove obsolete clock-count macros that are no longer referenced
by in-tree sources.

Removed definitions:
- CLK_IFR_NR_CLK
- CLK_AUD_NR_CLK

Signed-off-by: Akari Tsuyukusa <akkun11.open@gmail.com>
---
 include/dt-bindings/clock/mt8516-clk.h | 2 --
 1 file changed, 2 deletions(-)

diff --git a/include/dt-bindings/clock/mt8516-clk.h b/include/dt-bindings/clock/mt8516-clk.h
index 816447b98edd..4f8a35cf987e 100644
--- a/include/dt-bindings/clock/mt8516-clk.h
+++ b/include/dt-bindings/clock/mt8516-clk.h
@@ -25,7 +25,6 @@
 #define CLK_IFR_I2C0_SEL		2
 #define CLK_IFR_I2C1_SEL		3
 #define CLK_IFR_I2C2_SEL		4
-#define CLK_IFR_NR_CLK			5
 
 /* TOPCKGEN */
 
@@ -223,6 +222,5 @@
 #define CLK_AUD_DAC			10
 #define CLK_AUD_DAC_PREDIS		11
 #define CLK_AUD_TML			12
-#define CLK_AUD_NR_CLK			13
 
 #endif /* _DT_BINDINGS_CLK_MT8516_H */
-- 
2.56.0


