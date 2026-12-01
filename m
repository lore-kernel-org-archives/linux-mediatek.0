Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55DCC606A32D
	for <linux-mediatek@archiver.kernel.org>; Tue,  1 Dec 2026 20:10:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lAXg01Vy;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BZuP8GlE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=zrT6DbEJvz4ECExg43FNwTLdWyOBlYWHwiOjUGlCrug=; b=lAXg01Vy0o+Je/
	YMT1hp5njPD1IsNuqck0MbplWZNUxwoF0Epm0ccVHvwZjnH1ggY00NJ0iegdJLKdLwqhcptW6ZBhx
	ysSXDrp0OUXCDFDQsW0aLRnZZibybFuZ85Wm9WfmYRnGnq86fHAXuR2TrEbWrCEou/Ze4f/QYkK+a
	VPRDAefSr0cHvCTIFbvjPPeZHAdIUdyCxYJXOZsW7GoSP5veKH1HYjPU20kuKyBIlqlAD5C33k7kH
	eDlzOAcmmpn/BCComB8ZT6LKYuGi2NYCc9Td0QKByu2+WJIc1Sk22QGvTCDEBrkJ4UrNzhMQLJ3MP
	ApaYxNI9DYxY3zcJPT3Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYUBG-00000009Io0-05lQ;
	Tue, 01 Dec 2026 20:10:26 +0000
Received: from mail-ej1-x62e.google.com ([2a00:1450:4864:20::62e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYUBD-00000009Ijw-1Eww
	for linux-mediatek@lists.infradead.org;
	Tue, 01 Dec 2026 20:10:24 +0000
Received: by mail-ej1-x62e.google.com with SMTP id a640c23a62f3a-c516a574bffso986592566b.3
        for <linux-mediatek@lists.infradead.org>; Tue, 01 Dec 2026 12:10:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796155821; x=1796760621; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zrT6DbEJvz4ECExg43FNwTLdWyOBlYWHwiOjUGlCrug=;
        b=BZuP8GlE4ny4mTWVrrImRtCg1jXqpi7diSReMLS2cH24Iec+5/temx+jEITmbfQOID
         aTONdlJoJtC4ARfiiq1IcsLITewchCaVDsF2/L5xELkCBrhgTNjnvHxQjHqApdy6aTuJ
         qB4DsnT0pDlu+SwFixFMxy3XxcGZUgznOC4zrMLTkH31FTX10fVSejy58wpEYIDv+dkg
         DHKYYw37fFHBGtwj3Zigb3673DsJRHY326XWzLD5e5NLx+59O/wqP2YfgdZw32MBeLvY
         ianssoTWiivVnejWYu3Re3lUqKmbLEylzedeKTXQRweqPQv2T/hwBcI0eGY5yygja0DO
         Lndg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796155821; x=1796760621;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zrT6DbEJvz4ECExg43FNwTLdWyOBlYWHwiOjUGlCrug=;
        b=eNuiVl/wzEVaZlQaHAUG885Bif7tsiw4uwDmtxpj323ULNBG1lJqNXJwW2kSguhPSH
         TlebidA9cNuLzekvCZmfuHS8Meub//9J2qgh6nPRWnmb0x70GZr6NnipVur5mSNoH6Pq
         N+H7Kdq2Xty76U8A6MKipy4eoDY0Sb0U/Ue75X7QpGTDnXh1OGWic7BSzVG4GwKFdrLD
         /Qssu/O0ov41ID5ldDQtq7fasjhXhqki7Sc/yHq2gIZ4P+KQ2yNNDBZ73j/jeUb+zTXO
         +mhWeeyvOoFNaOBhj88tDwTTkjbtp5bvzYm5Nf0kfLrbz5Dl0xNgBHV1QTN2VCv681Nj
         aFRQ==
X-Forwarded-Encrypted: i=1; AL+hErFSpV9/whpV3DhBRQbvDpU9Gh3PUG6lKVhyB3+fWLd/ykvI0n/+ggRsoXJhtvWBtMSZm82iAcJCdMB1qWQtMw==@lists.infradead.org
X-Gm-Message-State: APuU4Z/8+saqmqDCjODxRRRZqF9vGa2x6mFnLB90UFVcCxym3bCXIO9v
	IUefP4PwYokrOCkvwM7GYbcVCaXIn8B2M34cNw22SYS1PWITYGysCmsn
X-Gm-Gg: AZFdTZe7CSCS14gpkHfXl8NmsDh3tvOEiUFWClAxQnsWjl656HFA6n+lIfz4hW56L6D
	IpD8oPDdN3ienWc35kpjHRwOV3/I/SROo/s9pRsViVmWJGgDlajjBg0hR4u0lmqSCNxbogJg9Ug
	x2WTyPh101mO6NvqXZfvaCl4a+n3i80slq3pv2m3a+HfphqN+DbitkdRqKbrR+9JjOET+ObGHE2
	oX6/9oy1TDbqKWz9wV2v8ZpRRO2nUtKcE6JOPHksJWw6PiA35sm91Bg9E02l99FO+ut+3k5+mqT
	gkzDqggacJs9CSokeoc/RttUqUqaMrMHSPYb8yJg08EyKSjEAJMJOUlRvvW841ud74oWTcbJ4bI
	CkuFc2AroHgiigrmbV2FIKsOFZJOKYElWkU5ZK76M5f92Q7RUHrnmXRK3hON15Hu7j22knh+kh+
	RHmf9Owd0st1CMDnqVQYcN/2p4dHxD7DtTqqAIX7O6Wcmo9xoePQfLAqDV5duZIk94w30/7ZJbT
	DEQkxmxEY5zhu74vbTZMWjLu5BAa6kbBnqxENJcwsI+TndPiJut9jp2F7TYMOznkYjlzGIKFXYC
	44jHVgHe8ORH90bzhnd2FOaSQddGlEP8eBAdwlinz+Tpc+57dugZSXX/yIfnReV8
X-Received: by 2002:a17:906:c10f:b0:c51:b21d:72f4 with SMTP id a640c23a62f3a-c51b21d76b4mr1872097266b.36.1796155821335;
        Tue, 01 Dec 2026 12:10:21 -0800 (PST)
Received: from [192.168.1.100] ([163.245.50.13])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c51fd431524sm299863466b.32.2026.12.01.12.10.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 12:10:21 -0800 (PST)
From: Alexander Letuchiy <asalde.le1@gmail.com>
Date: Tue, 01 Dec 2026 23:10:05 +0300
Subject: [PATCH v4 2/6] dt-bindings: serial: mediatek,uart: Add compatible
 for MT6895
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261201-initial-mt6895-v4-2-a7079f1d94db@gmail.com>
References: <20261201-initial-mt6895-v4-0-a7079f1d94db@gmail.com>
In-Reply-To: <20261201-initial-mt6895-v4-0-a7079f1d94db@gmail.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Sean Wang <sean.wang@mediatek.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, 
 Thomas Gleixner <tglx@kernel.org>, Kees Cook <kees@kernel.org>, 
 Tony Luck <tony.luck@intel.com>, 
 "Guilherme G. Piccoli" <gpiccoli@igalia.com>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 linux-serial@vger.kernel.org, phone-devel@vger.kernel.org, 
 Conor Dooley <conor.dooley@microchip.com>
X-Mailer: b4 0.15.2
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_121023_346476_DF34109C 
X-CRM114-Status: UNSURE (   9.39  )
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add a compatible string for the UART of the MediaTek MT6895 (Dimensity
8000/8100) SoC. It works with the existing driver through the
mediatek,mt6577-uart fallback.

Acked-by: Conor Dooley <conor.dooley@microchip.com>
Reviewed-by: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Signed-off-by: Alexander Letuchiy <asalde.le1@gmail.com>
---
 Documentation/devicetree/bindings/serial/mediatek,uart.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/serial/mediatek,uart.yaml b/Documentation/devicetree/bindings/serial/mediatek,uart.yaml
index 5bd8a8853ae0..a3969cfdea7e 100644
--- a/Documentation/devicetree/bindings/serial/mediatek,uart.yaml
+++ b/Documentation/devicetree/bindings/serial/mediatek,uart.yaml
@@ -35,6 +35,7 @@ properties:
               - mediatek,mt6795-uart
               - mediatek,mt6797-uart
               - mediatek,mt6893-uart
+              - mediatek,mt6895-uart
               - mediatek,mt7622-uart
               - mediatek,mt7623-uart
               - mediatek,mt7629-uart

-- 
2.56.0


