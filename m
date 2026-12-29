Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08831606A683
	for <linux-mediatek@archiver.kernel.org>; Tue, 29 Dec 2026 15:27:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=iS5cy5Ys;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EJW+70NY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=uPx550F2dhaRlFqOrjtU5knvzEB9Kqx9Yg4EAfjgj94=; b=iS5cy5YsJrfubc
	dNGlCqIj4X4tFFbxjzMlOdDnkSabQedKkUW+L/Wr5TvY7y7EHxzBZy+ZbySOFqvSceSGSVwPF3CxJ
	1SKH941C6Qmlte8+85X54+eGtxQLpvTk+Ht/DwYy3zdAgfLW5G+k5Yd2lMDSG+ip1Ak6+a3T63kSq
	AmesrS+POteW1n+bUj3QKfsEW8atesr18wsbbxyoUxykqMkG7PqZ4/Q0ZjJs3+av2g9+6sBBQr3Eg
	thZ8dnMACdcWSFGyQR83WZ7S3BpStXsvq4SxEFdJ+Vfdy+26WGG9k2HA34J+S9GPXoQvfYnj2hvr0
	ghitMKPnWmAXyoxMOYhg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiZ75-0000000490m-3Ego;
	Tue, 29 Dec 2026 15:27:47 +0000
Received: from mail-wm1-x330.google.com ([2a00:1450:4864:20::330])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiZ6z-000000048vX-15Y7
	for linux-mediatek@lists.infradead.org;
	Tue, 29 Dec 2026 15:27:42 +0000
Received: by mail-wm1-x330.google.com with SMTP id 5b1f17b1804b1-4a1fbd52ab6so43273515e9.0
        for <linux-mediatek@lists.infradead.org>; Tue, 29 Dec 2026 07:27:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798558059; x=1799162859; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uPx550F2dhaRlFqOrjtU5knvzEB9Kqx9Yg4EAfjgj94=;
        b=EJW+70NYO4AWC7UzM4ZkASNUpz27kFP5kcp8H6EpnL+tf8lLe93AMlk9FCPeInla65
         BEvIKwLW2iStJ+tVnNX9rx7BjBz0oLLx7lqkzkzL48SEWYSUmbAx80jrUOw9LsPtHtjH
         j2US9h2YCdFAVbhLveMD4+4KNwAiqwgAnpAjKqsFIP/3v8MCdGSQUJW/e7x/MTqDMuU/
         onMhevR5ZtNjHv2wU7ZOpAxjWCscvL9Wo4BrYuPPmHIxs2/dy8yl75ObeOGLzbK0rhqw
         5p1ZX71NsNrv676gRjJf6NgNm1Gb2ezyxa3g1Cnl5yk0HgQY+jL786S3ntpD+ohNWwud
         M+IA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798558059; x=1799162859;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uPx550F2dhaRlFqOrjtU5knvzEB9Kqx9Yg4EAfjgj94=;
        b=DunMptsZnjM3rcJISL4nn6m+oDKLHXnboZYXWZ5xas1jgZMcmSVSOQod3/zAuGZ017
         KVCxZJ9/B2O0NfDbaOXp1VCU7t5R3mKtUxglaPt+HiDJtRaF/+BZcDBRgGvwh2pDvxHS
         Xcqe6cwu0nrGWLdRdAqEYdPlItsLRfctjqOUmg/9m285P5PX+qS56aApVglhs2Ns2hjf
         +3Br3QbpYBsivXSuFjO2QrKnAkEsjpnAMKlc5l3vJ/Ga4DwweeQySdEAxKqtTR52ibwk
         RNNncY9EPpMwSQjKlXjE6yn2BAxJkxxrmPrTFoNyC09uQrALKWOI/Ui1shFFaYl8JQHH
         Tv4Q==
X-Forwarded-Encrypted: i=1; AL+hErHKnvqwUPz/wbwKZJi/1F5vt9JcIp3Dfi9GneaI3Vj0GhnLH4qf0grxNsqIMogyIspx8Try1BdGRYfZW75K3Q==@lists.infradead.org
X-Gm-Message-State: AB4q+uEC6JUGjhjbnqMWRJEfHJVI1Lvf2atXD3so7hKpBE5fj1Cb6Kwz
	DnZ4F7aV0Y71XnqRVbL0lC/xqjWPKFvqFpo04oG1NQFTdsI60D24eTwk
X-Gm-Gg: AZFdTZeR4yingsXVxc115Kseu03Jj+VHenqfgfKLGaoxuYeFFjKDwSDUsQrgGMV0ftr
	KQ/DtV9cpcYenxaCGvehOlVIaT2vdYmTXVY6C5QNXxszPosBtvq78+vsG8FN6BKzYNou7m2ex/z
	jFMamdDYk0Sd592L/fJjOZf8Ey6r+eK/c/HWo3Fjrap2KlptZM5LZLFGd/GpKX9BknvmvVNavWV
	TNzw4lzhS4pJ9iRqfGLZTw4hZnRZFKpR1QxJvf2aNh8c9xQXkHrViZNxFlP9twpAk1YzhRF5GJF
	+YKFUMlPojubyDhPN9bm8PNagVi7Zqk52dAPTy5mF1T1dSH/CLz839UNElFew7/inn6ezhOYAIj
	fTOaQyruvqo9tuwIEe3yNEALFB1+31xHfAVg81Oer/MrcAeqcs8qTv8kpNdNf9fG7AM4VPFwphD
	VqX9y7VjruBcMhhodpXYtpTbAEmDreKsxr/35ldHHe1skPaWbMKe7F4JS21cp29TeSH3DNQRfwa
	ss8YOfigkvxkT0fYQ1HtECOq+D649hgzpCzPKvgFAom1uwd70DVmMmszMi7Tqin5f2BePlSa/fJ
	tIpw2eU4JgrjM1xet2K0EDfwbQsg47WNeOVF8IeVpPiaZSr6ulr1uzA=
X-Received: by 2002:a05:600c:3507:b0:4bd:93a4:5101 with SMTP id 5b1f17b1804b1-4bdcf8b9125mr378026305e9.28.1798558059381;
        Tue, 29 Dec 2026 07:27:39 -0800 (PST)
Received: from [127.0.1.1] ([2001:861:3201:3d10:21d4:3664:9500:2a70])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda46d19f1sm351781875e9.2.2026.12.29.07.27.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 07:27:38 -0800 (PST)
From: Gary Bisson <bisson.gary@gmail.com>
Date: Tue, 29 Dec 2026 16:27:21 +0100
Subject: [PATCH 1/4] ASoC: mediatek: mt8188-mt6359: drop SOF links when
 there is no ADSP
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261229-mtkaudio-v1-1-07b0e52667f0@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798558057; l=1381;
 i=bisson.gary@gmail.com; s=20251201; h=from:subject:message-id;
 bh=FGM291YKTUC4/p6ala86yCQ74yKRS0UypsUqZpKPHAk=;
 b=8vpE0oayZfK2pFOZ4tFLOw/e5bzcdrAjBuuhNYZtESVUSj7taxZCQ4F7p87W6KAiJGdvwJswk
 3vhxR7XiataAfkJzGXFitOmVjqoQucjyq4nXXyMBLHeUERKgJsUqVuR
X-Developer-Key: i=bisson.gary@gmail.com; a=ed25519;
 pk=eaOrLwovHUZBMoLbrx+L1ppj+AH+TfgxkVhIEyrhkeE=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_072741_340773_BDAE15F5 
X-CRM114-Status: GOOD (  13.26  )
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

The "mediatek,adsp" property is optional. Before the driver moved to
mtk_soundcard_common_probe(), the card was limited to the regular DAI
links when that property was absent. The conversion lost this, so the
AFE_SOF_* back ends are now always registered.

Their CPU DAIs (SOF_DL2, SOF_DL3, ...) only exist once the SOF driver
has booted the DSP. A board which does not use the DSP therefore depends
on SOF anyway, and its sound card never shows up if SOF is not built or
its firmware is missing.

Restore the previous behaviour.

Fixes: aad45b8aa973 ("ASoC: mediatek: mt8188: Migrate to mtk_soundcard_common_probe")
Signed-off-by: Gary Bisson <bisson.gary@gmail.com>
---
 sound/soc/mediatek/mt8188/mt8188-mt6359.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/sound/soc/mediatek/mt8188/mt8188-mt6359.c b/sound/soc/mediatek/mt8188/mt8188-mt6359.c
index f07aeb637108..0406e3bcaa40 100644
--- a/sound/soc/mediatek/mt8188/mt8188-mt6359.c
+++ b/sound/soc/mediatek/mt8188/mt8188-mt6359.c
@@ -1336,6 +1336,9 @@ static int mt8188_mt6359_soc_card_probe(struct mtk_soc_card_data *soc_card_data,
 	if (legacy)
 		return -EINVAL;
 
+	if (!soc_card_data->sof_priv)
+		card->num_links = DAI_LINK_REGULAR_NUM;
+
 	for_each_card_prelinks(card, i, dai_link) {
 		if (strcmp(dai_link->name, "DPTX_BE") == 0) {
 			if (dai_link->num_codecs &&

-- 
2.43.0


