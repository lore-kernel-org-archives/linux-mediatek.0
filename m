Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 350EE606A335
	for <linux-mediatek@archiver.kernel.org>; Tue, 29 Dec 2026 15:27:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4pJtrJMf;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VJIMDlSc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=52tdLH1YpFTlo7cnHi0C0T0I14c1vmh1o3skDzkdnX8=; b=4pJtrJMfpUSBlZ
	UvRZc0XjMmo42OYCNaEeW2yIEr5dgkLphTvMvUXaBb/guE3eozhJzKZdY0lhQT3mCVY/HcHPp2w+4
	IBjRnGyKeFgjUyDMMp1LhHN7GWFKHbTxJKVsvwSUslMD7dBjoVdYaEYi7I2N6ODYh4j5uTkJ/NToY
	0g2NfuQzDLEQEseEpmPLYEcz0VGrFx454Vj/g/39owZnik4HsRhZxXm15Vau6KhwN9YtNANt3VWO0
	Q7u3jkSenQ1nBLvrSnEMEEyw2cOr3MJAl8/wZeDG2jXDfJLlOCTm2Rol8wJ7JD5IE/kJPKcLDNlX/
	0G4qOcxoJhyBfI6Dnh+g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiZ7C-0000000494D-3qwC;
	Tue, 29 Dec 2026 15:27:54 +0000
Received: from mail-wm1-x333.google.com ([2a00:1450:4864:20::333])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiZ70-000000048w7-0KjA
	for linux-mediatek@lists.infradead.org;
	Tue, 29 Dec 2026 15:27:43 +0000
Received: by mail-wm1-x333.google.com with SMTP id 5b1f17b1804b1-4bd882d75dcso52686965e9.0
        for <linux-mediatek@lists.infradead.org>; Tue, 29 Dec 2026 07:27:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798558060; x=1799162860; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=52tdLH1YpFTlo7cnHi0C0T0I14c1vmh1o3skDzkdnX8=;
        b=VJIMDlSc55Ree2adUnGYYxPyKSTmX1rbk3YpQUU6Vl9y6VutIzCStkyOLJJw/LbaEM
         skIiGhi+wsGDb1kotZi5Jb29Otx4BdR2dn2btBrOcKPjVd5h0O9aaXjN+7wpUZhWm9SC
         mOE5HlHPShSHaGxFSyrCh3Nc0WEBYB0diDNhHod3aWMCXeBFTTgib0kiayPD0tP8aSEe
         Qab11K1j0tXDRyLScEiJlpQC2GK9yueJ3kvD7Iofyw5/Nh/1GxOHFjFsmrJoADHTMGtp
         HOHY0voyvsZGP1IioxlQym5l5esMwVVYfbwpfW8z35s2M9jDLhHnlOfMpiNj4Ssnj7Ur
         axAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798558060; x=1799162860;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=52tdLH1YpFTlo7cnHi0C0T0I14c1vmh1o3skDzkdnX8=;
        b=O607xGT0Yi1dr4O5yggrxPlfVAzrOHZnFXEAnm5TgZorLLyMsgBd8cR/zZqDdnWn6i
         ny8CxhNWC17f2I/68GH/reQ3/VtMDMvtC0FecHmVAr+OJUQF4BgWwwUI2TAQmot+usFi
         nBWrhXPh6O4YUuc6zOf88b/xwn9YR/wxYT5u4IK5+GGVZKhpE9DWPjTu4J/ycvSAGigK
         5JX0rM1BsmAi+sz5q8yZeU6UO73pvuTBLRaRGm3f2JizECiK42dfojjZEVmJ6nS/htHB
         Lg3EznK6i0jSIM0LBh0A3x+lThdIpg6M3Zi0M9xr449vX0zFEFb7zjCT1CIpxL/wYOzs
         lsfQ==
X-Forwarded-Encrypted: i=1; AL+hErFbMtmSsZTtELtgQ7Wty5wEw/5cd7hbz7cHTO7Bs/ihE77tB3E4/ddkqmdTV2daRnMRjnlJmbntXyTpENqF2g==@lists.infradead.org
X-Gm-Message-State: AB4q+uETb8p83h0KEW5gb2ezCPdXR6Pv1g3bSKkj+QMjAmqcPgU8elAs
	tf73eaRw8GXo1ziDKpb13A+za0Hf0JvgQcnJopZMf3tBAzvPk5OKG1Qo
X-Gm-Gg: AZFdTZdR2GC/hhcd0kJj8VPwQymRx+bn41KWtw6JvTAlfpWyzpKscdTc3Y5m1CXQNEh
	ZXRmkraIMcDbaU0dJsloa8mCdGRZ9k8AerIfkemn9bLPtjKnmfQgX8J55fEeZIacZK3Rl7Nz92l
	zJkADns4lZWe0qQJtJpqXZVs3CnWCwr3kDLvmgeDrrIYWsqO50mVFvhzjgo5uwKss6eZE+bGC2/
	CXE0jWWBmH3V6xG/zJpDOxHoICDp8sOSi8QiUvt22PEv87mubTGCsJ3JwJsuvv5V17cnCnb8wML
	DGb2xBkKY1WaWwE/rNPC8P6fG3FP/nHUYthCtKtdIFnajLRm1em0DxFx5CL/L9fdQX+rkH1hyQm
	bp5zBuXlROJiVBDWhvHZOytBSQNJiHZg4hzMXkts08ix1jJqL1xcSVEC6YUgfIhRZekRvgvAzFQ
	pjNdV4YvQ812jo9jS2ieRhpfvGuMjNL7TC0IlrsI8DrZ/fZreUW3BUJ4hqctlwERxQsXg+g8Lwk
	Tshq1rKrRFlF5e6r40jpgkxCGCrYuzrrxM77i4/x3Zd6dIb2L1w8YPAFeYk4FYBggKXuCVwFJHY
	QiNrtGFpTY/Z2SL3oxZ9T1HASjSQXflPMxB1WQppCR+ObZCvVKY+A3E=
X-Received: by 2002:a05:600c:8709:b0:4bd:bba8:3ca1 with SMTP id 5b1f17b1804b1-4bdcf88fc41mr379426035e9.3.1798558060154;
        Tue, 29 Dec 2026 07:27:40 -0800 (PST)
Received: from [127.0.1.1] ([2001:861:3201:3d10:21d4:3664:9500:2a70])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda46d19f1sm351781875e9.2.2026.12.29.07.27.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 07:27:39 -0800 (PST)
From: Gary Bisson <bisson.gary@gmail.com>
Date: Tue, 29 Dec 2026 16:27:22 +0100
Subject: [PATCH 2/4] ASoC: dt-bindings: mediatek,mt8188-mt6359: add WM8962
 sound card
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261229-mtkaudio-v1-2-07b0e52667f0@gmail.com>
References: <20261229-mtkaudio-v1-0-07b0e52667f0@gmail.com>
In-Reply-To: <20261229-mtkaudio-v1-0-07b0e52667f0@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798558057; l=1117;
 i=bisson.gary@gmail.com; s=20251201; h=from:subject:message-id;
 bh=KsOCGNB90cUPFZjCNjwE3Go7gSXUGjCiCDklkTgVqjE=;
 b=zviIjP5RUiTPN8oxiMMwMwouPiUH6ERORVYCnj0XwoIdsFGj9b7k1qmlfE7tAlhk0FkT/9QKu
 TaRsrmfCkiUCEbLNqbZk0XyriB8kAfKN/ziPsl5gm7QNB6AtVPNIvU9
X-Developer-Key: i=bisson.gary@gmail.com; a=ed25519;
 pk=eaOrLwovHUZBMoLbrx+L1ppj+AH+TfgxkVhIEyrhkeE=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_072742_138286_1B0D27AF 
X-CRM114-Status: GOOD (  10.54  )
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

Add the "mediatek,mt8188-wm8962" compatible for MT8188 family boards
which use a Wolfson WM8962 codec over I2S, such as the Tungsten510 and
Tungsten700 SMARC modules.

A separate compatible is needed as the machine driver has to expose a
different set of card controls for this codec.

Signed-off-by: Gary Bisson <bisson.gary@gmail.com>
---
 Documentation/devicetree/bindings/sound/mediatek,mt8188-mt6359.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/sound/mediatek,mt8188-mt6359.yaml b/Documentation/devicetree/bindings/sound/mediatek,mt8188-mt6359.yaml
index 539de75eb20d..9e1da39dd03c 100644
--- a/Documentation/devicetree/bindings/sound/mediatek,mt8188-mt6359.yaml
+++ b/Documentation/devicetree/bindings/sound/mediatek,mt8188-mt6359.yaml
@@ -20,6 +20,7 @@ properties:
           - mediatek,mt8188-mt6359-evb
           - mediatek,mt8188-nau8825
           - mediatek,mt8188-rt5682s
+          - mediatek,mt8188-wm8962
       - items:
           - const: mediatek,mt8390-mt6359-evk
           - const: mediatek,mt8188-mt6359-evb

-- 
2.43.0


