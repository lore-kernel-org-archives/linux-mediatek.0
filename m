Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0286606A327
	for <linux-mediatek@archiver.kernel.org>; Wed,  9 Dec 2026 18:03:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2by7xPtT;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NO2PFmK5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:References:To:
	From:Subject:Cc:Message-Id:Date:Content-Type:Content-Transfer-Encoding:
	Mime-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=X5/Db0zAbIIg0ghqh4VK6BRq4us/tSQuvxQbrDuhigg=; b=2by7xPtTqGXYg4
	/ar/tm/seydSGL39c4Vh4kIFNJN7CnZ82+/HrbItNv2E/I1m4U+4cwoH+aAIvv3sWAukb272v8CAk
	ZLOtfg1y6NyultApXqRfNkSG2RGzeiKH0Okf9e4Msxic5AxVhkUwWyWvqPhjqGJpVBEWGBzYHUusP
	M8fdq421b3A4otRnJtR3zte964Qpak9ux0gDayJpl5A/v5eUTy15L75a9lm8fGVUQbHayoyUTTj98
	n20ywcdIvNLsaJZFjAZDaY+6Dznp1rCfsoexRJOoI/2Q35OHn3JVLBXVSECePs6DL1qno+vm0kRZd
	zeiFyOZSJtkbfPwTn7/Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbM1B-0000000Cw4r-2XPW;
	Wed, 09 Dec 2026 18:03:53 +0000
Received: from mail-wr1-x431.google.com ([2a00:1450:4864:20::431])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbM19-0000000Cw3s-0xCS
	for linux-mediatek@lists.infradead.org;
	Wed, 09 Dec 2026 18:03:52 +0000
Received: by mail-wr1-x431.google.com with SMTP id ffacd0b85a97d-48dfc0421d9so935352f8f.1
        for <linux-mediatek@lists.infradead.org>; Wed, 09 Dec 2026 10:03:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796839429; x=1797444229; darn=lists.infradead.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=X5/Db0zAbIIg0ghqh4VK6BRq4us/tSQuvxQbrDuhigg=;
        b=NO2PFmK51uAsZwOQycFXQTDsODdK9+xgm1w3XYCt14grp25iMqNBvvq6hvMeJDWTRq
         i/ETgMvYHMhssoE9vZbRgbubE9uBa28iU1a7diUeJg9KQb7h8zDfMLsLdw9fN/zLyNLV
         kgCyzUI7hhEwkf4UAI/oE1imzN0gLextCDN0dOLrTQqYUNFjDaOUoQZXbTpDRzNuveUM
         r3ZyCx4eAAhhJ32v84AzCm4PcgoOcP/suwbT2AYJFBHXHTSbIyHJIKu55j80hwIoVWTU
         nk2+0GJ9GaVW66SrTy0TirEi622asTohY+4yztuJ0CY/Zg+8xgByJPtt6/phzqiqy8f0
         Wyfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796839429; x=1797444229;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=X5/Db0zAbIIg0ghqh4VK6BRq4us/tSQuvxQbrDuhigg=;
        b=rbLTMDOL4BppuCSWe1DfOIGBxKPAqxH1ybG6HgZJvCadDersmbf/+hq8gNUMf1mRmh
         +gqMJkNnV8FTZUV8dvLxZao21HEWIFnrCn4WVZ9ddFFFNpy4U5qAtH/LBxKyTAhPLtVW
         nx2PRNqD4OLBNWahRTyiA3r8b2hU/l60/Y8TaDV+UMBT5JdKRNQktInm8OXOqK+tlO/x
         QqKUXKsRBaxEUvMXcvJ9z60wbnCbnolfs2hYlulpKo6c8QmAZclPXK/INdZSe1uOA2Ym
         5FvqQQHMIsjc/1yZ68cypYfpoPh7Buc3hWOnrnjO7WosT49/U0GnUNSRRqXaqwJKiKf2
         xdsA==
X-Forwarded-Encrypted: i=1; AL+hErFhOjg3mUBq1I8c9GoZx8rotKWC1G2SDyYBWdmrJdPMJDQsF+QslCHgp8t4g43vKYV3MKGEdPz+FijVW/k5kQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uH9nbs1F/g6mbyIcIlZDLfdltDVeFlcFDzym+f40Krq6KG3wsjg
	eyKkp9U/mhmAiycyLvf52EqMLXQ5JCTLn+VwAhMs+uQOV4NLWyeFpmZC
X-Gm-Gg: AZFdTZeNkpdjamQpfyd5R87wqcazlAQ6+vlBZqPIYzkGAvzXojaNAc1HnMQn7TtZ+Uo
	QB+1mbcLi5ITC6qELwG5t/A4FCJ9A1vCE5e3xlsXUv90dSVq/NJETb05z4BYItk9i7NeujM93VP
	eJqCvmMpCuvCyIpM8wUexfY9CHF1Clx9pev+oi4TfcTZywr2Ds3qyaaIFMDxZjvbluvhpCw0yFd
	fVmDoNHy1vwIUq9kyrSaxGpnMD0558fH4yyOyAYaQjRRR3TOOWLkLN2Hk6Z4z2lGfGfgjnaE9rr
	noE4U6I3aj5noeFQlD2pIBlYHWUbuQtiq8gGss4Skmmmvxgyb48DKrkmyNhQzdBCcOtgIvW/0Xq
	kXCpenQBK66eQlqHWXMZrIJY3NA4kRMXoQ/VraoW7tvKh/Dq+cB/ybL+N/oY9iNwnhAvbM1DoGG
	yf8X1i2vdqnyN9TfpFLCNtnQsoMaXpEY3b5YmLGvUyTQAWs6xiEQGyaM3kJfubWO9Bx6CWqfJy6
	40au4AmbLochG4J70xVs4pKoXp27N/K7/OIQe90N+69mxLYJEzwRf1kADfqcEs0xjMcSAQM4lgB
	9hghkc+A9Ow095XYHAj+3cpQdukhxaX8a74WsuqZKz2DEHeawpvaHNAr
X-Received: by 2002:a05:6000:4718:b0:48e:6264:c373 with SMTP id ffacd0b85a97d-4e048b6ec66mr6863310f8f.14.1796839428860;
        Wed, 09 Dec 2026 10:03:48 -0800 (PST)
Received: from localhost ([188.66.38.63])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e023ca733asm7783885f8f.4.2026.12.09.10.03.46
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 10:03:48 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Wed, 09 Dec 2026 21:03:43 +0300
Message-Id: <DNGEEZNYTZ5P.3C3PUCBS9BGZW@gmail.com>
Cc: "AngeloGioacchino Del Regno" <angelogioacchino.delregno@collabora.com>,
 "Stephen Boyd" <sboyd@kernel.org>, "Brian Masney" <bmasney+clk@redhat.com>,
 "Jerome Brunet" <jbrunet+clk@baylibre.com>, "Matthias Brugger"
 <matthias.bgg@gmail.com>, "Lee Jones" <lee@kernel.org>, "Rob Herring"
 <robh@kernel.org>, "Krzysztof Kozlowski" <krzk+dt@kernel.org>, "Conor
 Dooley" <conor+dt@kernel.org>, "Philipp Zabel" <p.zabel@pengutronix.de>,
 <linux-clk@vger.kernel.org>, <linux-mediatek@lists.infradead.org>,
 <linux-kernel@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>,
 <mfd@lists.linux.dev>, <devicetree@vger.kernel.org>
Subject: Re: [PATCH 06/19] clk: mediatek: Add MT6895 topckgen clock support
From: "Alexander Letuchiy" <asalde.le1@gmail.com>
To: "Roman Vivchar" <rva333@protonmail.com>, "Alexander Letuchiy"
 <asalde.le1@gmail.com>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261207-clk-mt6895-v1-0-50b3bea13c96@gmail.com>
 <20261207-clk-mt6895-v1-6-50b3bea13c96@gmail.com>
 <TcXydNskgLTHSg_s1LIe78tB_3JPNeyYOABzwlMuredpg7vsKnZoqctairBglM8L6JJ-dDgHoFO78GlIAILPjqBG3DjTEN2Ps4fdCGY7ras=@protonmail.com>
In-Reply-To: <TcXydNskgLTHSg_s1LIe78tB_3JPNeyYOABzwlMuredpg7vsKnZoqctairBglM8L6JJ-dDgHoFO78GlIAILPjqBG3DjTEN2Ps4fdCGY7ras=@protonmail.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_100351_284320_7235028B 
X-CRM114-Status: UNSURE (   9.64  )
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
X-Spam-Status: No, score=-3.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Roman,

On Wed Dec 9, 2026, Roman wrote:
> Is tck_26m_mx9_ck a true clock or downstream leftover which can be
> replaced with clk26m?

It's a leftover, the vendor driver just defines it as clk26m with a 1:1
factor. I removed the other aliases like that but missed this one. Will
switch to clk26m in v2 and drop the ID.

> Where is ulposc provided?

Only in the SoC dtsi as a fixed-clock, and that isn't part of this
series. It's an internal oscillator, so I'll register it in topckgen
like MT8192 does and remove it from the dts.

> These look identical. Rename array to something like seninf_parents and
> simply use it for seninf1 and seninf2 (and other clocks too, where
> applicable).

Sure, will merge these and the other duplicates (camtg*, apll_i2s* and
so on).

Best regards,
Alexander

