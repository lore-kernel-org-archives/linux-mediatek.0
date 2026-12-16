Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86338606A32F
	for <linux-mediatek@archiver.kernel.org>; Wed, 16 Dec 2026 17:37:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qmHugiOZ;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BztNibni
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=chLzHKaWjixdiJitCS0j/5K4sZyVgtD5rTC90615lA0=; b=qmHugiOZXxe7Z3
	neRX3bG8+u6xzO+/+uVkvCrkwJ6iswdfMMya2EbJivnaql7J4CsnQsFKTCWoo+G75qtzN9oVO59U6
	wf1moOZyMWG5fo8mrTvxJzn/L/5aK5XJqR4iqjTsvY5z+f/X5UXh7FIFiRKMUUYvrjaYutZ6M95sI
	H+Y9gDbr2bxFlYnQgzwUUWcG4+WUWzvibfWPCBrGQFLoSavHue9bib5rPrgyWo84uS+lENt0x7/UO
	FV+cHMumlhj2f8LK1XD/8ofbT599xHtDSau6n2h7QayxhAfOMEPVVjYfxJjFHg9YPMNmuXYYzi2D+
	vBKeqeV2kEjYMQiMBHog==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdswe-0000000EehR-0y0T;
	Wed, 16 Dec 2026 17:37:40 +0000
Received: from mail-dl1-x122e.google.com ([2607:f8b0:4864:20::122e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdswV-0000000EeaL-02xd
	for linux-mediatek@lists.infradead.org;
	Wed, 16 Dec 2026 17:37:32 +0000
Received: by mail-dl1-x122e.google.com with SMTP id a92af1059eb24-1b5d5df1f13so1843852c88.0
        for <linux-mediatek@lists.infradead.org>; Wed, 16 Dec 2026 09:37:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797442650; x=1798047450; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=chLzHKaWjixdiJitCS0j/5K4sZyVgtD5rTC90615lA0=;
        b=BztNibni2CDk9jKWLbh/39EjZG3wuP1UPBF5Pb+XtOjRvTMV29wA3U98l77z4Sc+/1
         TSK+KnvtEPkXuXmGQhJRplhBNl0FPB9mWzEQuytk7tNXXYSzvYhfe/2AltZYTt884fIk
         HVxpV97eCfVSb+jZ/Z0gx54WsUzPVVCDI4apxDo3MsdQUljceMTXd0TWXvqbZTl74wcW
         G//NET6mkBzqTDfsKUmNt3Kguuw110fAU2KoyqmUY93fofSLD+Xd6XdQ3hdSwVttInwQ
         fzZdcn8LoQTBFFXrwrCvoFLGi8Iw8vMb6IzDPXLQjQbtPiqQtzPanzLxaHDHp093C0Tm
         TNgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797442650; x=1798047450;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=chLzHKaWjixdiJitCS0j/5K4sZyVgtD5rTC90615lA0=;
        b=bN1i1oz7x5ivlnR3I8pHzRG/HN5LJ4NyiS6YSwqO34+pFtZddfhyE8EjluLDmCqVHN
         eavDxvV51xpLjSmARs4QQrUmTcdrwe7ERRGIlLpA+IgQComNQF88jKUkcBxV8iBE+Whg
         WZ+mzhIK+2OdH1ip0nj1E2trgGjedXUbk2V71l/CMpg2yG0k+albVEVSIHcOe9f5uNar
         wXZ1xf8shY+bprB9jD2gm2b4I+ytqHwwf1JhJslO6eq/C/bqfLF0mmLyxP0r/sNeoVZM
         NM8Pkc2rQpN5qSqavVT//XITPQmrGom4kLjQ4J5eIg1p4Zw3draBgzdyCuK7+XK42lJ1
         Zh7w==
X-Forwarded-Encrypted: i=1; AL+hErEkarKcFVgTn54y08a0J7nyGovv9JT70gGz/ZBkHJsRf0wtf9u6T4rKPjOSrj4fsBx161amHEMlNF2FJt2WyQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uGFK/HZGBdUxwhKVQmZdz9y3udPPyL99lNkyvsAbGADRQtA+M7k
	1TJdm1xazBoZbnhQ2IpFHpNnlCx1YgxBT2RC0PY/uXWkb1fLmqKz15af
X-Gm-Gg: AZFdTZew3bJ4TikzwTfPbxoNvgL2z/l6ULfUrleJyWMGpTvI3F9MtbduG5QHfbvDy5b
	sFYUNdBnT2Q66O1DoBT+KHBysnZYM/2CqqBLAE9JPR96djr9r9lqlLKdlqZFqJSfnv//LCI2JsK
	9g9Yeo7kTp7ioDllC7ikw7tW/vsXl1jMBufPPjrNkLzwoomg1qQiVsrTpr+hi7rxTDOCepO5ohr
	WZ9bt2bLWwJ4UCyp1s6pt6jtN+7av3QbE+Wtc8SibrRnPqJpjZuklM+6xOpe4vq1wX5y9ifwULX
	59/vYvwt9m0u0WrlQGuRGrm9TU8pLW2fc5/2BODmkueiNSjdMqv6Xk/m6OVXc5LRVKbXvMIAZBo
	lJUDYwrDx6BLMhA7m5EsVwJVc2HG/G5p4Fja7LLBspFOAaO2jHdWTgV0vrbY2i+IeWb65dNK6jg
	ZEY4ogyhJY5E54/4WocNNmorjHI7av6kAaQkx4aSdNzs/9KB+YlP0s7gE3kCrjjjTxguuLxNAYw
	bgXMwYZauCCjCV1p/fgM0EtwTnjQ+phwyb/VEhWj+ACOMB7gXd5Q49V/qkY/ylP9q/L0NSXl0tV
	GHISMonKWq/BEhgm9lIEEpXEAA4xVJMOIPslJ70UldD2uMzlSKV6CEz3u6mVtguiHzRU1jvzYCL
	tNEmiTpXJRHKvseue5dGEFKA9F3JxRA==
X-Received: by 2002:a05:7022:b154:20b0:1b5:5a87:5862 with SMTP id a92af1059eb24-1b85922e485mr3141982c88.21.1797442650026;
        Wed, 16 Dec 2026 09:37:30 -0800 (PST)
Received: from LAPTOP-7QFHI5BH.localdomain (p1188144-ipoe.ipoe.ocn.ne.jp. [122.26.33.143])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b78409a627sm12239515c88.1.2026.12.16.09.37.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 09:37:29 -0800 (PST)
From: Minase Ray <nemu1.2500.o.o@gmail.com>
Date: Thu, 17 Dec 2026 02:37:20 +0900
Subject: [PATCH 2/3] pinctrl: mediatek: mt7981: Fix names of wm_aice groups
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-mt7981-wm-aice-v1-2-f98ec6b99943@gmail.com>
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
 linux-mediatek@lists.infradead.org, Minase Ray <nemu1.2500.o.o@gmail.com>, 
 stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797442639; l=1669;
 i=nemu1.2500.o.o@gmail.com; s=20261215; h=from:subject:message-id;
 bh=gTCjk2lxPyhXuvSG8Ep+ckb42t8mSp0FuGuQsFO8YhI=;
 b=/mz39SZb/7xRpzvk9/sgu93rGdfcdCvOGh2SalyRr9/idWHrsBoc2aqbq1jfk1Wxu5MgKtTkl
 h9OSGtWd5qRBV5kna3CPS0/WGUSlO0VWOikTDbGqiEB3b8WmZVF8Gmc
X-Developer-Key: i=nemu1.2500.o.o@gmail.com; a=ed25519;
 pk=9wd0CUTSeF6wZ8XfZxKudI3ko8o+Fe2XFmlv3pc3Q4M=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_093731_062913_6A606D57 
X-CRM114-Status: GOOD (  12.64  )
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

The groups are registered as wm_aice1 and wm_aice2, but the wa_aice
function lists them as wm_aice1_1 and wm_aice1_2. The pinctrl core needs
the name in both places, so neither spelling works and these pins cannot
be switched to the function.

Use the registered names in the function.

No in-kernel devicetree uses these groups.

Found by code inspection with the help of Claude Code, which also
drafted the fix and this message. Compile tested only.

Fixes: 6c83b2d94fcc ("pinctrl: add mt7981 pinctrl driver")
Cc: stable@vger.kernel.org
Signed-off-by: Minase Ray <nemu1.2500.o.o@gmail.com>
---
 drivers/pinctrl/mediatek/pinctrl-mt7981.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/pinctrl/mediatek/pinctrl-mt7981.c b/drivers/pinctrl/mediatek/pinctrl-mt7981.c
index 62fec9094..4d82c7848 100644
--- a/drivers/pinctrl/mediatek/pinctrl-mt7981.c
+++ b/drivers/pinctrl/mediatek/pinctrl-mt7981.c
@@ -950,8 +950,8 @@ static const struct group_desc mt7981_groups[] = {
 /* Joint those groups owning the same capability in user point of view which
  * allows that people tend to use through the device tree.
  */
-static const char *mt7981_wa_aice_groups[] = { "wa_aice1", "wa_aice2", "wm_aice1_1",
-	"wa_aice3", "wm_aice1_2", };
+static const char *mt7981_wa_aice_groups[] = { "wa_aice1", "wa_aice2", "wm_aice1",
+	"wa_aice3", "wm_aice2", };
 static const char *mt7981_uart_groups[] = { "net_wo0_uart_txd_0", "net_wo0_uart_txd_1",
 	"net_wo0_uart_txd_2", "uart0", "uart1_0", "uart1_1", "uart1_2", "uart1_3", "uart2_0",
 	"uart2_0_tx_rx", "uart2_1", "wm_uart_0", "wm_aurt_1", "wm_aurt_2", };

-- 
2.53.0


