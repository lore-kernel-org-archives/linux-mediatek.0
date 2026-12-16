Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A13E7606A320
	for <linux-mediatek@archiver.kernel.org>; Wed, 16 Dec 2026 17:37:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=5FAG4X1D;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aL/EYyTk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=7RBPhSk4e3RZQmxRFVpDCeTYzUF+bF3lcuLoziC53IA=; b=5FAG4X1DmEeA5j
	/upIThOKhyvuKLzcdw3lJf49FowwRIQwNO6AQC5faG+EH4n6glt/JQCVlGU0PyXl+DTCgWEtr/hSr
	hLumNRcRcCa35IfT6XCFpbi6EgVyUC5QO0L7deK0is2rokSaAPfJpvZaR8dUSsX1cZS6WeFJJC3dp
	Tpl57Vy5NT0OKC8EiZd3BALqPErw3egbdblcME0xcsv6AXC4VSCMk0JfK9mD0RL9rUDIPAt1EqXpN
	7OhjJeXq5PbX71S5HxLTS8U0U3O3Ug7DIzu8cAQFK9ZHLgfe7vg20swriApQe1UDVGgWFY3tjZXgs
	KPLDUSsEfAn2YY85tSlg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdswe-0000000EehX-1Ilj;
	Wed, 16 Dec 2026 17:37:40 +0000
Received: from mail-dl1-x122e.google.com ([2607:f8b0:4864:20::122e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdswX-0000000Eebp-3M2u
	for linux-mediatek@lists.infradead.org;
	Wed, 16 Dec 2026 17:37:35 +0000
Received: by mail-dl1-x122e.google.com with SMTP id a92af1059eb24-1b546061d58so5233917c88.1
        for <linux-mediatek@lists.infradead.org>; Wed, 16 Dec 2026 09:37:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797442653; x=1798047453; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7RBPhSk4e3RZQmxRFVpDCeTYzUF+bF3lcuLoziC53IA=;
        b=aL/EYyTktPLaQ6qKLXf/MSwQ39cPHY6uGQYnr0YG+ZdC+L2SrVNIKv4kS/VskCsW2j
         NyxXVNt5U+LIsrZKcY0Iw4ZDvBtG8gdHhBZ3xj9EI5vlXO/u3by4qSRfiKyU02wgzUbW
         CXS1UEgrJcTwZMIM9AaexHKc8fiFJYsqLvrTzwJqfBp/nS3f6x7otWqDg+2cB8b4conD
         0BfB0gIpiSCraHXbEi7gbn5GmuPRhHCgWty0Mo0O7e29AB4G2vXh9BCaDmcu9QUytzQR
         AZ3o4QSaFalUJ16iGrrrfF6DfdNj2b8tlHtpIdD3xu8NjOAnnAPrKx9gz6+/OKidBuRr
         ZKxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797442653; x=1798047453;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7RBPhSk4e3RZQmxRFVpDCeTYzUF+bF3lcuLoziC53IA=;
        b=RRQ9uh4RLUxjzBXSnatH00y9HqBS5FK4ykp/FLH1OH+kiX+kQ4S4Q7IjRhf+fCMd75
         j18CqVKpUsyKebJVgyxH17KopTKLm1EGP6rofd49zzhsCA9sL5w0oNqujXQ5cGPbJrFi
         rSy2BEPEDeCdTj3+Ekwb4wA/G7MnUuJy/G0vi0qbVBB58sZ9Djq951QKJkqKgdf1LkvO
         csR2pNKQP+nrcHzsxKXoB9S66g33s0FexY4eTwncLcdShsJ89y3kCwq6bAgGqcO3x5GH
         TyVexZe+cnqwJ6gkQjS7iJXsn6Ufx4cGOMJ384Li5hZVOme4kq9lDHrx6/JkpMqVa5/E
         U5iw==
X-Forwarded-Encrypted: i=1; AL+hErG40FsAwN8mqqGI+YZuQeYabwBKUmFMoIet2ChzLUiUaNTKqrL2XiD/nkzfx7Bl+wpG08hR2p5SyRF+bCdtgw==@lists.infradead.org
X-Gm-Message-State: AB4q+uEb0Qd94MsI//5zEGxbObUFHz0VpMQkZrYegUU6Bs6dnCumavq0
	Y0HLNRqYbTCTnOSlQqmVvFr8cqcwezplB7jc6NW5etEi1mHf8xhC0AZL
X-Gm-Gg: AZFdTZfhrYHrafbakVuXjXsm+NdZTwu3K9lkV44s6etjuAf1CSRQ1qy5kPl2xjFpecs
	UlOZwbMAzELiKFctamr1RSQYMtDYl0aUaq2jGDomBYCVHH6+hHI2e7G+q/2wasruYwAMSlktj+s
	8XLSKnNCLCDP7vFlwomFNHVcFd8VMRfCv28z3CBvv7w7HqvCiVFZPu4bS8LJmJUiYyu01p24IOH
	pzEuOhc8+M6yRumNksXQ48q8Jpb7NA7s4kSGiIjAG1KqoFAVVunb4Mapws96rQ67yknLj/QXNwS
	5ugbuiftujRJYkc5kbIbthAn/lFhCFnlUWV2LdVfniOqR6EC3vXfKIIgdEU5Ml5SgKrAUMsG+Mv
	4OmJ4VbUU+QLQ9QFrHcmJkfDNZnWoal+4QnTWgAQJA6gKPwpKv6fXNAOJru3x0u4Lsdut/ZTtEt
	SNHGjjlGjUZ1gIUCOMBuyVtCfqpSwVz+Jcn1wKyMabl871Pv1+ExoV6j85NbnJSj+Ej8c5ALfTj
	BlXS8Rqu8B116MKdlWfVds9OIhrK57McTCnqkT1NZxt2H5TlsIeHbRINvTtDZs87hapttnw9qLx
	t+yET/PmQyPwRjTq4bvJ+ON4jZCHT74U39loqYDMNz/9kpS3hogpXcSXJ/W97ilNk7AyVzqc4oD
	YVyWQAl3a2CKErNlno+1z0XFGX0M7rA==
X-Received: by 2002:a05:7023:d205:10b0:1b6:2d35:8630 with SMTP id a92af1059eb24-1b8e7ed86f0mr2731280c88.2.1797442653090;
        Wed, 16 Dec 2026 09:37:33 -0800 (PST)
Received: from LAPTOP-7QFHI5BH.localdomain (p1188144-ipoe.ipoe.ocn.ne.jp. [122.26.33.143])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b78409a627sm12239515c88.1.2026.12.16.09.37.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 09:37:32 -0800 (PST)
From: Minase Ray <nemu1.2500.o.o@gmail.com>
Date: Thu, 17 Dec 2026 02:37:21 +0900
Subject: [PATCH 3/3] dt-bindings: pinctrl: mediatek,mt7981: Fix pins of
 wa_aice3 group
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-mt7981-wm-aice-v1-3-f98ec6b99943@gmail.com>
References: <20261217-mt7981-wm-aice-v1-0-f98ec6b99943@gmail.com>
In-Reply-To: <20261217-mt7981-wm-aice-v1-0-f98ec6b99943@gmail.com>
To: Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Daniel Golle <daniel@makrotopia.org>, Sean Wang <sean.wang@kernel.org>
Cc: linux-gpio@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-mediatek@lists.infradead.org, Minase Ray <nemu1.2500.o.o@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797442639; l=1349;
 i=nemu1.2500.o.o@gmail.com; s=20261215; h=from:subject:message-id;
 bh=IHtZOmCcNvlCURy5TMPUka7H13f+dUtvianMhAEr0Ss=;
 b=Y92P9w5zrRelJkK7WO3z5RddOBldzxcD6J3DpCg18IrX5kGc1b3W5xA9EFi/PG29LL49peWaG
 5BugPNDDz1ID7eP625jPsQWVUfOU3zJRULbV2SLl4ubk5uyLpjVPX4d
X-Developer-Key: i=nemu1.2500.o.o@gmail.com; a=ed25519;
 pk=9wd0CUTSeF6wZ8XfZxKudI3ko8o+Fe2XFmlv3pc3Q4M=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_093733_872880_225EE105 
X-CRM114-Status: GOOD (  11.04  )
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

The table lists pins 28 and 20 for the wa_aice3 group, but the driver
uses pins 28 and 29. Pin 20 is a typo, fix it.

Found by code inspection with the help of Claude Code, which also
drafted the fix and this message.

Fixes: d4059de43328 ("dt-bindings: pinctrl: add bindings for MT7981 SoC")
Signed-off-by: Minase Ray <nemu1.2500.o.o@gmail.com>
---
 Documentation/devicetree/bindings/pinctrl/mediatek,mt7981-pinctrl.yaml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/pinctrl/mediatek,mt7981-pinctrl.yaml b/Documentation/devicetree/bindings/pinctrl/mediatek,mt7981-pinctrl.yaml
index eddbd73f1..991136c02 100644
--- a/Documentation/devicetree/bindings/pinctrl/mediatek,mt7981-pinctrl.yaml
+++ b/Documentation/devicetree/bindings/pinctrl/mediatek,mt7981-pinctrl.yaml
@@ -128,7 +128,7 @@ patternProperties:
           "wm_aurt_2"            "uart"      30, 31
           "wm_jtag_1"            "jtag"      20, 21, 22, 23, 24
           "wo0_jtag_1"           "jtag"      25, 26, 27, 28, 29
-          "wa_aice3"             "wa_aice"   28, 20
+          "wa_aice3"             "wa_aice"   28, 29
           "wm_aice2"             "wa_aice"   30, 31
           "i2c0_1"               "i2c"       30, 31
           "u2_phy_i2c"           "i2c"       30, 31

-- 
2.53.0


