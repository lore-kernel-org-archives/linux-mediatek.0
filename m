Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BE98606A31D
	for <linux-mediatek@archiver.kernel.org>; Fri, 11 Dec 2026 01:50:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1R/Dg+iS;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=azVMxANe
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=JlOtopgGVaKY8tKnFPL0bX5xuhupv621kFtI6vjvJj4=; b=1R/Dg+iS269ilmmto6mM3un+nA
	VnCmN+dOzHWFOuu5ssZ/2vA9JHqplc/vNRmmFhWcFCT2+ctH8l/9rncTT8atnqP/9gGn94gLSSZeZ
	ZnVkcSnikyG5LrJG3o7fHbYP65a3IUUrv7HS83MyOD0adiZj9wUgdms3WqAAImq3RPSl0nJQgMKOo
	GILDXqFU/wgYbW7ct66/UY0JnEe4tq7RpiTFX0f2Uw7j1wkZhgJMCdjDZvap8NGSFTwkpnAwB69ch
	eFI/WI5YDsme6hhcRYM2f+E4nle+H2M/E6Q3kegV1E9XwSE/4/ETXw7BADWQXzUSCOppUkughjcoA
	h7v7J0jQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbpmc-0000000H3CP-1OCW;
	Fri, 11 Dec 2026 01:50:50 +0000
Received: from mail-dy1-x132e.google.com ([2607:f8b0:4864:20::132e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbpma-0000000H3Bn-1ATR
	for linux-mediatek@lists.infradead.org;
	Fri, 11 Dec 2026 01:50:49 +0000
Received: by mail-dy1-x132e.google.com with SMTP id 5a478bee46e88-386ab9ab619so550262eec.1
        for <linux-mediatek@lists.infradead.org>; Thu, 10 Dec 2026 17:50:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796953848; x=1797558648; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=JlOtopgGVaKY8tKnFPL0bX5xuhupv621kFtI6vjvJj4=;
        b=azVMxANe7P/0GN3RfNFJLsNBs2BpJpP2Wb5RU9u0vrybMAgWIXFuE0YQRxGo4gJ+gx
         Xm9+MaAcCsGVuqk4bHRfc7I1eygmunt6+UYnt/Su+Dv61+LHyZU2SVYPWmgwr7aMdwv8
         yf5giF7N+n/apojgyezPMqSyiR1iet7mtyO3zbuLCcmTLRL1cTQ+6a4yn0pNHfEOaOHI
         +gORLOy0TJMp/IAxBe2ofyxGGeF4hF1dmuUJ9pHjvOUsrlTQf73DwfcAoZ08RNeso36M
         c9x3OYkckLkbKPEGZEzb7Pe8I+dD6jTyEvm/GbSjJt4cPll10IT7rtBFwmhQIk58RjkP
         jF0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796953848; x=1797558648;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JlOtopgGVaKY8tKnFPL0bX5xuhupv621kFtI6vjvJj4=;
        b=XBIsW3ggXJjrTce6MASmlj4eqRpwBLtfdzdu/Q/aEv+w1h0GhvgdsGisUhh247/ELn
         28gMiOoDBtNlj3yRcasTgy6Ie/8m/s0jCaVgXZLgP5rnNR3Sv28cFqG+yjD4WPm/uaBz
         DZXocPS1mnmTC2Cq4w302NbGXWwXuqR80wBKR++teHteD7V4gJ+pn+ulyTmmxlyxUT75
         1S/XFKWKFcIZ0UtX1F8VIklIVtlh/YUznpCYbhAKGTmgYCgdkZsZbpov2svIQQnlgS6H
         ydKtS2LG+ZKIONAFK2Yengbsaw0sROXG8VFH4XVU7b/I8DoBZnuO39cqka+Uit4oPffb
         lNvA==
X-Forwarded-Encrypted: i=1; AL+hErHBgAccOPKmywSz5OJm9a/SNVmyB2fMmdyQeacaH1bBIo/qKsOZldoP7C0HpvoK8FY167kCGVDuTyk74ZEyIQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uE/eYtIwflLCN7FNOCn9+CfJ5R4Bg7MsPGtPKBtqBuzMmHmQMfH
	E/kTxO1oHhNEcasTjGnQNyluESMFgylFHi2wQKsDlWdT5m4e7NN1ygb5POe4HQ==
X-Gm-Gg: AZFdTZeyq6sRlEFpJ2VohJIaw3qm2P16DHd4me1iTAyO4llDaugCgIKeZ0nNnsoSpmY
	LSkEBNA+AlzJuipF4FTNk12OWnLwKwKMuw18/rIlpui74AxPEo8wxTCBt4/+JYA46y8Qjs7rtlf
	WL4ctUsiN5EYaR5gbTbWqbVoizP+l/g3fTh3hCVmTakDhsYKc9ALjPHgSEpIoF+R8Nx2TsT6Byr
	fjmNAnc1w7Lh3L0jCsnbcvceY1Rwt14Hu7mqmJPSfAie0XJvny/hAiUPOMgjx2mIrre0Onh08ZT
	36HoxdruN7PY49EWSIp7aQ1+2uWA3rxujKuMKwBcteI2hRKcF0VrO+CON80CAqsB4SS5XRV/4Ig
	re8j+LKv9uX+fUa1LT6OABUQCxIz9Qrt32Iu7yiSKQZ4KwSRtMN+777jXhX/UXHgj+hqB57imC/
	Vuc/W2gSkrjV5EUIltL/ZiVYrYNhsGLkjRYZ5fQ1zmPeKS29KsQP9p8cJi9GSvdzvjIRCOHYcpb
	0Z/nhQAtAHXj6Sw577Mqr0oPqZTfVV4yWKn6olyT9JE72hdYNV1hLkWmujRaZawWOJtUny/0Wun
	VouGDgXXkrf67U/sLJNqsiShmQTYmfrJuArw
X-Received: by 2002:a05:7300:aca8:b0:387:44ca:2d6 with SMTP id 5a478bee46e88-389e35aa9cfmr1066310eec.8.1796953847449;
        Thu, 10 Dec 2026 17:50:47 -0800 (PST)
Received: from yyh-VMware20-1.lan ([45.32.131.238])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e77b9345sm429484eec.24.2026.12.10.17.50.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 17:50:47 -0800 (PST)
From: Yanghan Ye <yyh94306@gmail.com>
To: Felix Fietkau <nbd@nbd.name>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Ryder Lee <ryder.lee@mediatek.com>
Cc: Shayne Chen <shayne.chen@mediatek.com>,
	Sean Wang <sean.wang@mediatek.com>,
	linux-wireless@vger.kernel.org,
	linux-mediatek@lists.infradead.org,
	Jihong Min <hurryman2212@gmail.com>
Subject: [PATCH wireless-next 0/3] wifi: mt76: mt7996: fix EHT 320 MHz beamforming capabilities
Date: Thu, 10 Dec 2026 17:50:39 -0800
Message-ID: <20261211015042.2960411-1-yyh94306@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_175048_316077_A6A275B7 
X-CRM114-Status: UNSURE (   4.69  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This 3-patch series fixes three EHT 320 MHz BF bugs in mt7996:

1. Share the 160 MHz BF nibble calculation to populate the 160 MHz
   fallback for 320 MHz EHT stations (Jihong Min).
2. Fix 320 MHz sounding-dimension bit packing (shift by 2, not 1).
3. Clamp >80 MHz EHT beamformer ncol to nrow so invalid matrices are
   not requested.

Jihong Min (1):
  wifi: mt76: mt7996: fill 160 MHz BF fallback for EHT 320

Yanghan Ye (2):
  wifi: mt76: mt7996: fix EHT 320 MHz sounding dimension bit packing
  wifi: mt76: mt7996: clamp >80 MHz EHT BF ncol to nrow

 drivers/net/wireless/mediatek/mt76/mt7996/init.c |  4 ++++
 drivers/net/wireless/mediatek/mt76/mt7996/mcu.c  | 25 ++++++++++++++++---------
 2 files changed, 20 insertions(+), 9 deletions(-)

-- 
2.43.0


