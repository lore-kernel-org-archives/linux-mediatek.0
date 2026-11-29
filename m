Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BDA6606A327
	for <linux-mediatek@archiver.kernel.org>; Sun, 29 Nov 2026 01:48:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=flCGxIGR;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HarFM8PD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=BhIiGoNsmbPnxwcNpeJkWMxot0DjA/c5P01ozL8Wc0o=; b=flCGxIGRiUqRvz
	36iKWmVrgkLQ2hVKXFD+mMoFAA0OpqaPGcgYbYLFznq/rtBBNrWna48S1DMHdRGQcDLZ7y2H5V5+S
	0hNzghaLmN0pam+QQWgHkn5syQGfj8i7sxAQbRj7jQAXjLQlbj4XFFi0SkTsn9XH6xPs6bUuEKBfn
	B/mNcCE+X9OlsQJLWUI3vSsgmxOJhXtSASaHxyIngAx+33OO4jBVxHbekUah0l5aiCjaly6RhgbuA
	cRo4ueXg9AAIBCR/Put4wzeTDAvpWYvzkWoEaWtty0chahhAIqubF0UJRpnoLE6mt8Uat39x6N921
	/jjVYjVZxXIBlaFNviEg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXU1N-00000001Q2N-3Y7x;
	Sun, 29 Nov 2026 01:48:05 +0000
Received: from mail-dy1-x1329.google.com ([2607:f8b0:4864:20::1329])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXU1E-00000001Pp2-24Aa
	for linux-mediatek@lists.infradead.org;
	Sun, 29 Nov 2026 01:47:58 +0000
Received: by mail-dy1-x1329.google.com with SMTP id 5a478bee46e88-3863db981d4so13184542eec.0
        for <linux-mediatek@lists.infradead.org>; Sat, 28 Nov 2026 17:47:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795916876; x=1796521676; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BhIiGoNsmbPnxwcNpeJkWMxot0DjA/c5P01ozL8Wc0o=;
        b=HarFM8PDOH3AR/27u2cuGm9PaAyEwN8VOMlv0Yh59Cy9EQH1Kx5kM4jsqLymabpEwS
         4apVsBW6BEJQGzZ0G9Qeg9boNr5XIfqEiinBPuN1jn0YWVi0nsxQCEgUMvBqCqzdZa31
         GlamhWHcq4y9P9BOUPDiOW1VylosCkE04vIzcl4xFw1wZdWARSScYaMf5H0AHvFCT6xU
         G0hStUvkj3ZyW6JcVt6Ac5eRr9N16JMYxs61LCDVti2iuBuDeZAUSAYYIlVD/0NXmBTA
         sWUg1S7mtXFyQnf8PJQ10NDqFZcXTkE5ispAqYUFYVhSdJaE6nYP/FiDL71MPG3+1LXY
         +FSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795916876; x=1796521676;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=BhIiGoNsmbPnxwcNpeJkWMxot0DjA/c5P01ozL8Wc0o=;
        b=g+9tRiRkoQMD7p/zacl5OFJfdkwsmgSzXgu2buEZgviJr3R+tJOeRUoe8LX1Taq+Ba
         4irQ0MgouYKsB4jrlJ77j5kDoofBzaeepze4wlIEcYAp30NiXyyV3r39N7dKJ5U1+z9s
         YE68i1lehjjOG4NUZlOnAbIKjo2GpQeQmsS3wbOY2d5k8LcozIYVICYF0Rk7evCa37/C
         C2dnunTJ7kE0SsmG4pyRH8Pm3qwU8p8nzLsLa7WZXp7AUMLcViTZ9Iq8w2Qmaa5KETDM
         NenSAoiCDKIpjS1e29JVmWJSwIz+vYqah54kU36pqTlnJ3ZhEUk00BZlew61aJzu9IlO
         eoHg==
X-Forwarded-Encrypted: i=1; AL+hErFESGhwkwp/+lXuN/87hDHwr3rCXTZ3pOorFypmyLQP16SOJMJjNO6+fgr2bLqFqEx1C9VGdSl/j0RiAusxdQ==@lists.infradead.org
X-Gm-Message-State: APuU4Z8lL1twwTU/+kvgnjq9/DjjzY1q2RRMdoVGQaT1Exvb3Enl9imG
	KC0DdUVXdwre56CBSw/+AX4jhZMVxq/a4X9zsN8Q/Ewfo5KVvueDau3L
X-Gm-Gg: AZFdTZcX893VjJ4Jo8x6yvh+1E1Y6K4NIGyEuUve6GA/3vU4N5VequAU3xUVXd9ff8l
	z1ezQTu2GnM/mPVNLzT6T4oh4aLD8U2lIjwf3cVJuuqdGRwT3Adf6xa7HdCoFeibQrcrxaNVsk5
	EHkcNHXf+RXEKMTO3xRuDs7GQt9S4/wCuCogq48wq79VWWFDmmZ0GDdcE3+3kYoesnXrW8GNnnS
	WcuOTOYrkIUhMS8cOlUx/06iptH2t+9huKzRyyAKpfnjq5asYzHyJgsyv/bMb5+e9XmCwxpYdQQ
	nE5HouTOCnxC/1PNY9X+wbPC32LZiiyvphQxbMHqUbIa7H79hv5tvwzFfrLbzfUmuwgim8aWaD/
	qYWEwzcSBw+x3cMLYp6/3oNLcIlZXtEouN7eBJExeGMFdd/+o4VbdO6rezTFDj01WolYO7gLbRh
	wJeU4b1pq0RK7Nx5gsMKKUiOUTZp9Y+jvwjTSDZGZYY4jy8xR/Zwle+q4dgdDi5/U8s9QQNZF7H
	GI98fWmELM6c0cHeF9bVXtoJdmL2dnpPbri5RoTA64CyBdszZHDUCuywBe8AaKCj59JJcn9y8gt
	lwET/Uu/gULyHaz9oRM9YQxwcZFSZ5845GHpn0dQe9ZUAm/abg1ZW2NsmCT6q1Q=
X-Received: by 2002:a05:693c:60d7:b0:386:a01f:a31e with SMTP id 5a478bee46e88-386a01fa8a5mr26425876eec.29.1795916875787;
        Sat, 28 Nov 2026 17:47:55 -0800 (PST)
Received: from buffalo-ssd.taila54753.ts.net ([2a09:bac1:3b40:a18::2ff:66])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm107620417eec.11.2026.11.28.17.47.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 17:47:55 -0800 (PST)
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
Subject: [PATCH linux-next 06/33] clk: mediatek: mt2701: Keep CPU mux descriptors alive
Date: Sun, 29 Nov 2026 10:47:18 +0900
Message-ID: <20261129014745.3375923-7-akkun11.open@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261129014745.3375923-1-akkun11.open@gmail.com>
References: <20261129014745.3375923-1-akkun11.open@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261128_174756_548350_8DB63F24 
X-CRM114-Status: GOOD (  10.41  )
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

The infracfg clock descriptor retains a pointer to cpu_muxes
for clock registration and unregistration.

Do not mark the array as __initconst, as it must remain
available after init memory has been freed.

Fixes: ecc3a07f599f ("clk: mediatek: mt2701: Switch to common probe/remove helpers")
Signed-off-by: Akari Tsuyukusa <akkun11.open@gmail.com>
---
 drivers/clk/mediatek/clk-mt2701.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/clk/mediatek/clk-mt2701.c b/drivers/clk/mediatek/clk-mt2701.c
index 5ea0c4acaf1b..73df452e1cfb 100644
--- a/drivers/clk/mediatek/clk-mt2701.c
+++ b/drivers/clk/mediatek/clk-mt2701.c
@@ -479,7 +479,7 @@ static const char * const cpu_parents[] = {
 	"mmpll"
 };
 
-static const struct mtk_composite cpu_muxes[] __initconst = {
+static const struct mtk_composite cpu_muxes[] = {
 	MUX(CLK_INFRA_CPUSEL, "infra_cpu_sel", cpu_parents, 0x0000, 2, 2),
 };
 
-- 
2.56.0


