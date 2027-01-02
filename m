Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52224606A31F
	for <linux-mediatek@archiver.kernel.org>; Sat,  2 Jan 2027 00:57:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GiNEwj99;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UGQJxZA+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Message-ID:Date:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:In-Reply-To:
	Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=tttmDUv8MC3qC5sMCCwDeDngsCMXHV05+OS54elRaR4=; b=GiNEwj995IY+VnACf2LTeLnPTx
	6n1MLbal4my7aaby/RCQWqQ6m5sxkqqPcmRvRaccbGBBzSi5yuuUVFrsS7XqSDTHTGrIG/a7WELhI
	BS5Yuq8gf1skRw06wlLPYAyRxYJIs3n7ZgbcFYGqyxJF7NrIjM8QKZUHGwqQDaUluAGzrhb7wxofz
	juoj/oR41YyXP+85a4tjnO3bZxeA4RTR8smWQgaJ/0KGV1JULep5/6l+iXmsT1yCzoxU7Va8NHc21
	NULrdxHMuvOYrRxhCo8ldTyGMsea2sphUSELIJL+Lt8XZyUK9fkoMV9EcFQbt0MbphlFk62wX5kRd
	xtc/kU6Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjnQt-000000021vu-2PuE;
	Sat, 02 Jan 2027 00:57:19 +0000
Received: from mail-wr1-x433.google.com ([2a00:1450:4864:20::433])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjnQq-000000021vD-47eF
	for linux-mediatek@lists.infradead.org;
	Sat, 02 Jan 2027 00:57:18 +0000
Received: by mail-wr1-x433.google.com with SMTP id ffacd0b85a97d-4f21e863430so275401f8f.2
        for <linux-mediatek@lists.infradead.org>; Fri, 01 Jan 2027 16:57:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798851435; x=1799456235; darn=lists.infradead.org;
        h=message-id:date:content-transfer-encoding:content-type:mime-version
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tttmDUv8MC3qC5sMCCwDeDngsCMXHV05+OS54elRaR4=;
        b=UGQJxZA+HwIWGfYKGjjNuSJZ4KKhhRvlKMkqIEpqyXtBn05NlJOky24CBqZAq4Ry1V
         BEX9H/eLiZQobDLR5b0tyb6iyxNobOCKgwQcLAiHNwvZ4vmHljtCpDFTWgjTwngyo3/t
         22Y1mILE7Qf8okSRO2FjfnN/NtGRA3Imz2z9nCnIDcM9cjfAiJCElnUNns5d3HwSiLco
         lPZQf8ak8wackuTfn5yaAf0OXreEtXUXGG9EsYsY2PiPj2ks1mZLpgJf8UE6+SBcPiwA
         A8BwW2XmLvo0htDoTDB7CiL6Y1fQs3Z7ODrhsj6FdKQUrcVcao5ELxOeDfHGmmWjTOys
         eNpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798851435; x=1799456235;
        h=message-id:date:content-transfer-encoding:content-type:mime-version
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tttmDUv8MC3qC5sMCCwDeDngsCMXHV05+OS54elRaR4=;
        b=VY826/Gcse7R7oooEIwauJnEcohI+M+MsycTwEOqUKY6CaeVoNRy5gbuHKHUvKcthE
         xmCIDK/NUaiKypcbQv0vgYCpNbacnWg3I2wQfdGbtCPbnzuvsh63NAln6dvRsAifbAto
         uwE0FU+tL0JL8qoCHJhlIvYVT5DZOC3tihnRHY4Vie5JEw4FozH9XRoKjzwPXL0urjM9
         QDZ9m13CDOzRg+uCYKVJY0lcWvsNcZRjHPF2WVjDzOfQmxTU65w/KcpcgWU4Wjzv6l/n
         rqS7Bh8bfi7fhcoo62IoQooAUyYJY5yP4bwoufENE3dlxu3sXqQl4dvC9PqWhUXcLFEB
         pl8A==
X-Forwarded-Encrypted: i=1; AL+hErFZJmmaAUEBPIQKP+G2a2SUGY2uHW9TkDkJ6Y7aalj4bhD17ZZLnDlFxSyQJ3cYMuxEKp67zFP2RjdZP3X4NQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uFN0aZvEn5pQ8cEtZLzuSlpkYXHxq8MrRh8PC3DR+35VX+Oopwo
	Buj0BqlGCnTzQZzGLWW4/08m5a4MtEbPMmm8JsPiZmiTEV0CdArFNEzs
X-Gm-Gg: AZFdTZeaxPAwGno4LwWaKVG2IP+XyYW0kmGAjtLL4CwtyKZ88lxOMYlc2lpTr24oDgp
	uYfMZFfQWC8TvEN8lclZAB7rXPTLChYnSfdpW/Ie/YJOyatCNrJCfUCkKEX8VWKssG9zFriZmUY
	gR3pOQ8xp/Gtyr740VdosqfUf4/RGVuDoWBi4XQ1zb+a1VVcHT6/jGsPwpV0qmX5u58XxD6Bqrd
	1MwP4LGaM0VhZArcLFzLLxTvbPeDN69lp5XDMhWvDyyFKFFeOFZytS/XyLPc9upav4/BytAmBLz
	gPEGk5oDdQEMqy5msg+kGNOtJSDDdnKDO3oqOMYP6QfUWcrM9y1zV17mVNIfeKsF78BUAo1ceUp
	Ud4k7UOLmDCAIb6TyYD9vxlMGQx8byoHn0PqJF8NNdzCwTN87Xkqfj+iLwScrotXTHMfzssDtIJ
	iiROcYZ0++mNNkpzU6FZqLNRP0YrYkooonInCoX89JULpuzD7KHpQ6FInFxf3/KPGAczHVdSuHF
	ne8n2Dgi2njd/o14guuuX4TQ1tvHIh6mcHi1hgJ5TdmvLuo2uYygV2ABjlhzbO1nLK7UoP3DrA8
	ZfnuTkYmOgYGg6fcdJzzOm46QPeFZJlLL1SySmN6EU8Efe7XzpreXUfFpHZpsucUtikCF/puV8z
	p+zr5uIyCBGsaTBlVzMPlx0tNNlzl0VriSzdcsJ5beKgHf4WWcsNZkiK2UqgFzsHQGm8AR/C35m
	PWXOiMM0TkWUDq16tvSLgrYjwV95dYEPQi9wvqsqIKcwSqwQ+E2vGo9/hCHWt21Ce1zRJ5zWIHj
	cKEdDsIi+A=
X-Received: by 2002:a05:6000:4402:b0:493:d5f0:4e68 with SMTP id ffacd0b85a97d-4f00deef6b2mr41771671f8f.36.1798851434617;
        Fri, 01 Jan 2027 16:57:14 -0800 (PST)
Received: from localhost (static.85-10-207-145.clients.your-server.de. [85.10.207.145])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efa439c8b8sm85226326f8f.19.2027.01.01.16.57.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 16:57:13 -0800 (PST)
From: Gleb Pesin <dormancygrace@gmail.com>
To: Felix Fietkau <nbd@nbd.name>, Lorenzo Bianconi <lorenzo@kernel.org>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Pablo Neira Ayuso <pablo@netfilter.org>
Cc: Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 netfilter-devel@vger.kernel.org, netdev@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-mediatek@lists.infradead.org
Subject: Re: [PATCH net 0/3] net: ethernet: mtk_eth_soc: fix stale and unbound offloaded flows
In-Reply-To: <20261231-mtk-ppe-flow-fixes-v1-0-4db1d50e6e8e@gmail.com>
References: <20261231-mtk-ppe-flow-fixes-v1-0-4db1d50e6e8e@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Date: Sat, 02 Jan 2027 00:57:11 -0000
Message-ID: <179885143186.1368188.13283738655713485273@gmail.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20270101_165717_028934_006FCF91 
X-CRM114-Status: UNSURE (   4.81  )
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
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Please do not apply this version. Patch 1 removes the flows too early
for blocks bound by tc: destroying the filters then fails and their
offload counters stay raised. I will send a v2 after testing it.

pw-bot: changes-requested

