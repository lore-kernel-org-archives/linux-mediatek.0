Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B37AD606A31C
	for <linux-mediatek@archiver.kernel.org>; Sun, 29 Nov 2026 01:50:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=TzxURrSZ;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jwM6tirr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Jomb7zFmZWlOAxYzNUZ73QbN/cN4GQslQqTx9eDucEY=; b=TzxURrSZ0CsDIi
	m/DbMeBgrGHvQ6SdSnWfRu3mOts9Ajs1An30EQrtUILQ+ipnF9iPImZgBL0n5b/tm1ignYhDEY3+e
	EnR/iMhJ9ca18trAkh8YFuVznY9qmDGrznd+7KGv6rqW7Zs4GmPhoDYMS34i+15ChHjRIvOVqAaHo
	rAnFRNSZEjh+H3Ok3JlhvSCjIHoX8fMKZDRJpOHUhwmcCAB8ZpywgMCuZS0TiqMKDHP3VJfrIsQ7b
	KHb/JEfbD0uHyiESKQyJoTs4APnkcktd9B/HvpHKxp3CNKZ8NF8SfzFQ6y8PhKH7p5xyqR36EkaMl
	Jt8X0vvETRpTaEhs8l8g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXU3t-00000001SL2-1PDb;
	Sun, 29 Nov 2026 01:50:41 +0000
Received: from mail-dl1-x1232.google.com ([2607:f8b0:4864:20::1232])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXU20-00000001QqN-000y
	for linux-mediatek@lists.infradead.org;
	Sun, 29 Nov 2026 01:48:48 +0000
Received: by mail-dl1-x1232.google.com with SMTP id a92af1059eb24-1a2761c69fbso14467327c88.0
        for <linux-mediatek@lists.infradead.org>; Sat, 28 Nov 2026 17:48:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795916923; x=1796521723; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Jomb7zFmZWlOAxYzNUZ73QbN/cN4GQslQqTx9eDucEY=;
        b=jwM6tirrkzzf6fZPLPcoziUp+I0nuzToq8Hi+TppsDPA5EK83+g+n7HX3LvVv0Gv+h
         sDl4Q+FN8SVt4keYbCxuZPm2RAbFO8L52TVDe7Wy4EvmF8CYUf2fOiB+9Umx0P/S4idn
         b+7++qUWn7bI3aISq6giyGc/ABmAPOMNdVh3QI2iKMQLz0ytE0zTjqf8eXJSJAuJ/5cw
         89S64ZKLlfzp8XpbeMtLriwkGIyVydbPeKXVF2qIHXzRIvHogmKae724C0bEY/eVB82n
         0wJlZPA0aXSVYvmqbwvgD4zaSb99ws9VJXZvmU8EwPOM77hjFdL1fq66ja0RjgfsksJO
         dTeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795916923; x=1796521723;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Jomb7zFmZWlOAxYzNUZ73QbN/cN4GQslQqTx9eDucEY=;
        b=fclF+r5Sk7KFtkuidpJ7Y1Le2PLTHF1hKUVG9iB2RIc2e7pYz+ux6ICN6A9Q3OcG/v
         Yvi7qCPevcsn6/h7dlJKphYMmhblg4Q4UtsT9LPoB5K8/HuJ3FpIMBnuU6rB1RlX5PnS
         UOP8UA/CyrFJHmeqCl6dfboPARHTGbkNJC/EAxINeVkZcunOuNuf9RK74qETa4Smzz5m
         MUIhMOjnptdhdLGceKPFWQpfmGa1nFzlmYdqjhjckhWjiMV3kQ4FqJ2RgUT62Ksq0uqX
         Nr+wI98eSRo+v2maPChk8DJyHEuXWAFGClBbTi3tTrKVBI8y5RA4hIdlI5tfR/aq6B7T
         sQzA==
X-Forwarded-Encrypted: i=1; AL+hErEySIet4oHRI3bHrQ8aMcnMqdzH6CE0M0b87dFclx0ZA9EFMrMCBrcYyd0QFvrMZYADe+fdUf4JUolv5E/jvg==@lists.infradead.org
X-Gm-Message-State: APuU4Z98cO9gtl+HX2IeWWfV9ptGoQ3WqByPmB5+r/EwSH7r/kGTzL13
	bJYokHEE4gc8MZMVxnYIO+3abhoVCSu+JzewKbFy6cERyvq1wq3u+q/d
X-Gm-Gg: AZFdTZdHRZ2yX+giEuq1r6uvjeaS30/4gB0BjhUWZjc0EuTksScKubBb++gJ5tR8uNJ
	X6FQE6akJAZs4Z4D4vk4r2xBvusJ8P3NurZ0qbm6i+Da5y1u3LyXrnGZ8yfjt/NMuIbB9Rakobb
	uR/EQoky8f1kD2/x7IfLugIOQXZtdQvGI5MwYP0sl5CtKNcfXDYGH4ER5+57CbSMuGvIa6Tvpaa
	SwAjg8wbkQXbL+nOKEnU2IQPj2DSryUZiYDnlTGHPERK0Mu+Cqq+7+pxPY6AW/ga3y3tSszDVRK
	d3A/1m//7gofDJY3VDdgDWNNmf1yXg8Wtx3ffEYzFCv6jf3PHmVipMhA/0elc+U++yM6AwoZucN
	drofxUxgjWuMW/tFF0qGRgFFXhFjNuvEOicsqoA//v7zTWbV+0hFmFdo7jmDU98JucheoN3lIu3
	NJ+aM23lIIAFOSJJ+O0/OrhbyzkAH9pE1mcFtOK5Rf/eujuv1mnjq0s1E+o9sDxPkP+UmbjHL2w
	92ryvJkrtFUHff/bxUeZoJirA6DlWIn/+5+2aURRJa7hfQt3rwzIdhBzwrk0jv0SfbenE/pqm/h
	IknwX1fnenXFAugqlwVE3827XPD3KMCAM4yiqoapkAyNq3GF752A39bmhlJvN4w=
X-Received: by 2002:a05:693c:61cc:b0:386:98bf:c6c1 with SMTP id 5a478bee46e88-38698bfddfemr27288083eec.26.1795916922979;
        Sat, 28 Nov 2026 17:48:42 -0800 (PST)
Received: from buffalo-ssd.taila54753.ts.net ([2a09:bac1:3b40:a18::2ff:66])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm107620417eec.11.2026.11.28.17.48.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 17:48:42 -0800 (PST)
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
Subject: [PATCH linux-next 23/33] dt-bindings: clock: mt7988: Drop unused _NR macros
Date: Sun, 29 Nov 2026 10:47:35 +0900
Message-ID: <20261129014745.3375923-24-akkun11.open@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261129014745.3375923-1-akkun11.open@gmail.com>
References: <20261129014745.3375923-1-akkun11.open@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261128_174844_082654_B61C44D3 
X-CRM114-Status: UNSURE (   8.19  )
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
- CLK_ETHDMA_NR_CLK
- CLK_SGMII0_NR_CLK
- CLK_SGMII1_NR_CLK
- CLK_ETHWARP_NR_CLK

Signed-off-by: Akari Tsuyukusa <akkun11.open@gmail.com>
---
 include/dt-bindings/clock/mediatek,mt7988-clk.h | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/include/dt-bindings/clock/mediatek,mt7988-clk.h b/include/dt-bindings/clock/mediatek,mt7988-clk.h
index 63376e40f14d..5016070a39ba 100644
--- a/include/dt-bindings/clock/mediatek,mt7988-clk.h
+++ b/include/dt-bindings/clock/mediatek,mt7988-clk.h
@@ -252,26 +252,22 @@
 #define CLK_ETHDMA_GP3_EN			6
 #define CLK_ETHDMA_ESW_EN			7
 #define CLK_ETHDMA_CRYPT0_EN			8
-#define CLK_ETHDMA_NR_CLK			9
 
 /* SGMIISYS_0 */
 
 #define CLK_SGM0_TX_EN				0
 #define CLK_SGM0_RX_EN				1
-#define CLK_SGMII0_NR_CLK			2
 
 /* SGMIISYS_1 */
 
 #define CLK_SGM1_TX_EN				0
 #define CLK_SGM1_RX_EN				1
-#define CLK_SGMII1_NR_CLK			2
 
 /* ETHWARP */
 
 #define CLK_ETHWARP_WOCPU2_EN			0
 #define CLK_ETHWARP_WOCPU1_EN			1
 #define CLK_ETHWARP_WOCPU0_EN			2
-#define CLK_ETHWARP_NR_CLK			3
 
 /* XFIPLL */
 #define CLK_XFIPLL_PLL				0
-- 
2.56.0


