Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C54F606A6A6
	for <linux-mediatek@archiver.kernel.org>; Tue, 29 Dec 2026 15:27:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=wx2pNmwb;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C26kPjRJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=1JkFDjLBnOme6cnYukNyECfug2WUgISPm9NQNiHdMrU=; b=wx2pNmwbJmVxtDdWZGhRrCwAvZ
	WjsvXceUIqmHnRIVCm95SahTCBZoN1q/1JXIb5ObrzWLVIFvmg/TmlBotkeKZEPuufnSqyCzVIPBT
	WeAuZd+82/sEdPmmDejlLN8TlRB6umngiyHnCXTKhg9RUJ5CWfHdjegBZTU7i9o8vIKHad5TudDEE
	XITtCzHNi6/Yn97O3xSuyAajtDtQ01+1semCTM3kJ2+yf41x5xHZFQlPWBQZ7iWPopxvKI56NblBh
	r3jwnmjodwlqtR1fYtRfB0d3dRniylqi+qaR2Qmk9glIIaIUkrYtFaLGGc+4ZgSvYcQMZyHa0G5ZF
	rlMc7sOQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiZ71-000000048y0-24NU;
	Tue, 29 Dec 2026 15:27:43 +0000
Received: from mail-wm1-x329.google.com ([2a00:1450:4864:20::329])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiZ6y-000000048vU-2Qcu
	for linux-mediatek@lists.infradead.org;
	Tue, 29 Dec 2026 15:27:41 +0000
Received: by mail-wm1-x329.google.com with SMTP id 5b1f17b1804b1-4bf379eea15so12440145e9.2
        for <linux-mediatek@lists.infradead.org>; Tue, 29 Dec 2026 07:27:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798558058; x=1799162858; darn=lists.infradead.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=1JkFDjLBnOme6cnYukNyECfug2WUgISPm9NQNiHdMrU=;
        b=C26kPjRJ7YYuqfaWoIdfxTZDUnmFm2Oy7qSIu4PKjSPNXcosp2QvH2OkJU/lRcY+f8
         mkeLfcCAbg56N5b+dJm501ktQtgb0pVTUpcK0/WvZ+VXGzw7vPe+nX32xJMvn440tARD
         8l1BRh41Ykr3zovhipcDPBEr36OS7cIxuJ1IyGq41kwgAeFnLurG4qyKiP2nTWyodUar
         YBriUnS9ZTVSR68laLm3o8uxCvxu9QP/Fo+ciVr3bjVUF/mh7fKNOh8nZwIFarLVcNX+
         irGAMyKrBXkAmlx/b5L1Csk+IO1buXEtlMv7+hNGbsDHAgb0BWO1guuyoMHJgQn5ZoZu
         ollg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798558058; x=1799162858;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=1JkFDjLBnOme6cnYukNyECfug2WUgISPm9NQNiHdMrU=;
        b=dnFoXjVzqJBDOEAP6OaGQbBKr1rIDeHLAmf+ObWSK4lJ35IaYz5DZkungXVhMSIuF2
         Y/uyeF1QJNZoL4BG/5FM8eo/Frz8iR3oke2VQZ2nTo8IuVXuXFY46a1AO96P47PpMJof
         NI9CDqVpTshsRKYWziEZGqp4SK8oA+RdeFUM8sLom8z1gy7EQP3JKY0Ath0bhQDgO3HH
         tG0qN20u4+wlL70xlX/8t65r4l9xSDBCZP3OxepvpfEEr7l7T7BZJWVibDrIdqZ0a7nA
         lwut19mxL7DUFpiX0iyvJ1rrRW8SQguQxYUq7dDel5H5o+a8ldqnj0nMDZcwh+epOnnH
         rX5A==
X-Forwarded-Encrypted: i=1; AL+hErHtgJAH16oFR2JNw+jqbgoHH82UggS2jJ2U1hP9bn/I/ibIH8grLcH/prWmQC/VgvtmWv6ch0V0qPUun/+u/g==@lists.infradead.org
X-Gm-Message-State: AB4q+uHD/tAWru7QpCKCqwnHEOxH5Agw3I1Wyxq3X2mMIun/qCeBCEv6
	7NqQwh0HqJmrARI3ZbbNxolDQwutJc4IAQlPIIBThULwfVixCPxa73mx
X-Gm-Gg: AZFdTZc3+UsuqUYTfKgWTg53ASsan0Gm6Js64j+sQJnt3dkxnCxQayy5Fjbb7+kXscK
	byOlEbs9BO12mwRzXaoeq1JFEir4VoXXoWtm2+xr6YVwAHOTYJ7dk+XQ2tbi1Y4iDgxfBI7aUSs
	YYPjtIiW8lAlI0kzT0cORpZQz/eLGMBm+D/gPE0x2W/P7F1BXIPzHMpAdIKZjSIuIizKcmC/Hk0
	w/rgYDTbgWR4PJ54FZjeoJNB24IobzbsxXOZHEK9samxFqwXUJtSz1qbMLF48juyW/cJhVIkrcR
	6gfEHEzp9EJzpX8gxcTrwTRcrB5+dS9tC/OtFEhsuOCikR1FRe5FaKoWpobD8mES2+i2TVrgrFW
	LktqCkupDsPbUlOJYopv2rc1BByRTppNZiKbQ83GyWdiZFxHJDrDGsQTLyXJ1jzkz/uFdv075ms
	/2pNU1Lp5ksV9hw1wbS7I0qXQtxgytQml8MdP/E/YaqgEup8emnXmxqjgzL1yF/9V4JbHTuOMQz
	WWuZvVP/Ntvji5bTvHBeAnA++nCH6xpzMv06fwOuC1nDKqUYRDRcbDDnay1wNsSry02LE+Z/wo3
	6N1GYDeR/Hzn8QP5xCzms/2p6JmB4bBYEE0kMrPsNb+eAeSkbZtA3wQ=
X-Received: by 2002:a05:600c:8b32:b0:4bc:549a:d69 with SMTP id 5b1f17b1804b1-4bdcf8958efmr346030115e9.8.1798558058311;
        Tue, 29 Dec 2026 07:27:38 -0800 (PST)
Received: from [127.0.1.1] ([2001:861:3201:3d10:21d4:3664:9500:2a70])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda46d19f1sm351781875e9.2.2026.12.29.07.27.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 07:27:37 -0800 (PST)
From: Gary Bisson <bisson.gary@gmail.com>
Subject: [PATCH 0/4] ASoC: mediatek: Add MT8188+WM8962 support for Tungsten
 devices
Date: Tue, 29 Dec 2026 16:27:20 +0100
Message-Id: <20261229-mtkaudio-v1-0-07b0e52667f0@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAFjRM2sC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDIyNL3dyS7MTSlMx83WRjSzMLi5RU05Q0UyWg8oKi1LTMCrBR0bG1tQA
 pKubCWgAAAA==
X-Change-ID: 20261229-mtkaudio-c39688de5df5
To: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Alexandre Mergnat <amergnat@baylibre.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Trevor Wu <trevor.wu@mediatek.com>
Cc: linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 devicetree@vger.kernel.org, Gary Bisson <bisson.gary@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798558057; l=1339;
 i=bisson.gary@gmail.com; s=20251201; h=from:subject:message-id;
 bh=bb6v8uFagz6VxJ7h2uhnUgO/m7+KKYlUcjP4vObykIw=;
 b=KpES0IbaPyvGlzx0UnI+ULKtP5fWLHxNAcyz/yVV040NYN+IDdo/Mz+96KjSlTkae2Fn/UA+H
 b/TIQIZo5ECCb2Q/t4kUCp4/7Q77kgrchhdZ3rzvRxiGuyOcUBnmedY
X-Developer-Key: i=bisson.gary@gmail.com; a=ed25519;
 pk=eaOrLwovHUZBMoLbrx+L1ppj+AH+TfgxkVhIEyrhkeE=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_072740_661185_8FB7FBF5 
X-CRM114-Status: GOOD (  12.66  )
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series adds support for the WM8962 (I2S) codec with the mt8188
soundcard so that it can be used on Tungsten510/700 devices that are
already upstream.

The series includes 4 patches:
1. small fix to allow probing the soundcard when the adsp is not enabled
2. dt-bindings addition
3. wm8962 support to the mt8188-mt6359 soundcard
4. tungsten dts update to enable I2S and HDMI audio support

With this series I was able to verify playback & capture over I2S as
well as playback over HDMI.

Signed-off-by: Gary Bisson <bisson.gary@gmail.com>
---
Gary Bisson (4):
      ASoC: mediatek: mt8188-mt6359: drop SOF links when there is no ADSP
      ASoC: dt-bindings: mediatek,mt8188-mt6359: add WM8962 sound card
      ASoC: mediatek: mt8188-mt6359: add WM8962 support
      arm64: dts: mediatek: tungsten-smarc: add audio support

 .../bindings/sound/mediatek,mt8188-mt6359.yaml     |   1 +
 .../boot/dts/mediatek/mt8390-tungsten-smarc.dtsi   |  50 ++++++++++-
 sound/soc/mediatek/Kconfig                         |   3 +-
 sound/soc/mediatek/mt8188/mt8188-mt6359.c          | 100 +++++++++++++++++++++
 4 files changed, 152 insertions(+), 2 deletions(-)
---
base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
change-id: 20261229-mtkaudio-c39688de5df5

Best regards,
-- 
Gary Bisson <bisson.gary@gmail.com>


