Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD44B606A31D
	for <linux-mediatek@archiver.kernel.org>; Wed, 16 Dec 2026 17:29:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3z4+Z2gS;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kiFbp4Tk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:In-Reply-To:References:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=FdihtdUwPUkPzLQI9oV+pS4wka07uIeliXUBUmk4HaQ=; b=3z4+Z2gS/4jPH9CN5xyhfnmxKm
	ou4GciMx8yPvMnGiCNqloX9xF0JWbHtRjoibzvMcPbQgvXt1pLYHQ58MDvEcrOodftMyv3I71/flU
	fAohOJRj1lkeYQejpS9hV94+AUj07CZPyayA4hJKKqDkAxV3+xdp7kvqtSf91k1/C8nXM5ScFLcw1
	X+qAKXCL7SLwLDtnytxePyMOIv7tXFPonsj9BVAD/RpDVRFwgfi/R9IFoeqdm1NbpWf7LdYRaI7g7
	3gGbMZuIvtz8K9o1ZgnnYh4Al4HVpSuDuHS8MCdPUwLjVRVREKjfQAPR8YORQJO3J6lvqKmTNt+kp
	lCw/AeSA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdsp1-0000000EdFu-1Abn;
	Wed, 16 Dec 2026 17:29:47 +0000
Received: from mail-yx1-xb135.google.com ([2607:f8b0:4864:20::b135])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdsoy-0000000EdE8-2DSF
	for linux-mediatek@lists.infradead.org;
	Wed, 16 Dec 2026 17:29:46 +0000
Received: by mail-yx1-xb135.google.com with SMTP id 956f58d0204a3-67db8985419so2421010d50.1
        for <linux-mediatek@lists.infradead.org>; Wed, 16 Dec 2026 09:29:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797442183; cv=none;
        d=google.com; s=arc-20260327;
        b=BzFEmpN3k/lH6/f+us0Zl8iqbmWuNxirJvG/Z4iXTKk8I6NZ5JOnxmLl3aGlLMwEJ+
         cH3Iqk1sAI5TXi2w9hAqx/h2R37amDKdQz2HsXr6VdPkbvXt/zCSSGeRVBxIKl+FSPyT
         T2TZWRymq12q1uPH5mnqQDm0VYpMUygX0XYCUHarnsVSauDxq6YqXOzHz7J64tECiEiP
         CTsGs7J1IQxv7SyaW23r9tw8pUITLdtKbtwwUs6qd0NjdF1JxVuPtYtc/AMd16vgZysj
         EvQ7OTG1g+eCUzCXfTzITMO0zLUglsiBvuQQK46ZFpby5JvBP6X9giqVgT8MDxBXhfdf
         qGvA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=FdihtdUwPUkPzLQI9oV+pS4wka07uIeliXUBUmk4HaQ=;
        fh=a2fionOP2BCttXBbt/7c9Dpbmbpp1Ie/j7W7qAj9Gwk=;
        b=VqlJdy7tK1cso8YIyS1gTxBx9Or+On312283U1cdFrzktRXqEpueBtQD50s1PhNOrG
         YiXnjfMDxHFTozLM+OB6o12NsMWK98ovzrPZh5c1BggC0ua0FroX1rIXWO7rbP6YGZC2
         1kh4g2owPmC9opLzeSZQ2w94FEH0lOOtlEvkv53VBbn5/9e/ywdISQrazgLwsu+TxHjA
         jXrgNM9u+0dcsOb0OoEJD4ifBiMHjIGG8/UebsnhuHoM41U3JIhCcI6EhxxVi9uOrOI8
         9GlwWR3qCYdGcwrZDE2jXXqpVSa3mtg0imh3Adaltc8R6416fEoh29sxcY+3sMLGUBJd
         82HA==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797442183; x=1798046983; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FdihtdUwPUkPzLQI9oV+pS4wka07uIeliXUBUmk4HaQ=;
        b=kiFbp4Tk6guHKiJWU1Nn67V19KHm55OtNQyrrTt/l3q4YRIK9qGuOl222TMHx1Kwv0
         JSw5kEFATQdetzm0oDzUrhXxc1g0LfFRc1SkIEdC2PjX1i1zibWm+v+yzNEOrjpCcs47
         w607UOHVtdEjy5QU3ooOhX1pDIp3EkQykaWECgjYsi0LzChK1b6gqLYleVQr0dZDmQjA
         HnejXkXWm5yPtXmUsIU/WkJ7uVB5Opcy7RX+MdFgkox0teweH0LWwzR/zat46IHOiIQW
         2/yEFCsSpEDxrwrr0rySgKBLzFSTgl6YmD2j9UlINUg/HN6FgO6de6BltGNI8v5/34jq
         bkhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797442183; x=1798046983;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=FdihtdUwPUkPzLQI9oV+pS4wka07uIeliXUBUmk4HaQ=;
        b=k2M5s2/585NWx4keHC+JX+wuhS/NjBAPKN8ncfhmnV3dMC1yLzoKx2XBGQ+BtWTAGW
         gHcrI6CyjpGQ/gdbcYzcvv3J5IvwMGmXnHEHqvp3KiaWU4nre3fVpbUyLasyWGnyCWC2
         OdakIeTHEtnlN9eyRB6aCGPdPNtJ5t17bGxOH4Ob9ya0Af4r9juzjSKqdw7cEFZN7400
         wScOwbyE51qDDRYOr6SbyfnuzJAInsD5UXoPG5rUf3W4KhArfzV4gIaLlw6C1KXBAORJ
         jjCQMcSPXcuxM9u1e7fZMenx9uUI/rfQ1a5nGRZxuTOB94M3Qd+AFdmqOvWupYuqHv83
         3Qog==
X-Forwarded-Encrypted: i=1; AL+hErFHz4FBpOU895PMWbWEIFh1s3XOF0jUGOYYZGGwbxggLpWJoFUrKVUGMAy1zgEsvp3bLiPS9F4tJese9bWAtQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uF9t/2+LnG3XlFaZMehTEHu6yb82qRbc/mmbukXHyrxVou64+kC
	U0D/9gSrPKPBRMjl62b3TnqqDkeSI8gamjqrfuXKRHUIVuopJazn3z1OUJ/cncYNIYGXrMancaE
	RS7MN1uXlEOB/FF/q7mTAwqdQZEhUKyU=
X-Gm-Gg: AZFdTZfOXjWUXXwtSEmEQjQP52EcwsuHGmmULqdnVCerVNTsezvaMU8knCjDa/KK/WK
	+X7MuxyLxgoQZulKWLChqkxd2swR4XTYCpkmaxutZ6D08foW2p7iRZ+jKZWNzETAHDqkjx8Is6r
	c4TCmcn8rNHPlnanmOBsWYx8WefEHAqE+/a59rL82dfVz1+zFZkS6UsftEEN4joaRPvP07DGO2K
	Rvf235m0LYGfO/nUgCag+Cy9VUIndqytIKJgQ2cKnW9vnmF9kS+kmc+KrHtW7ilsAQdaJRCpxu7
	a+DMk8soK1sBLlz4J540hIZDZNsO2nYj0eASBpWqRNue7W/8hK7B0ErOnF1KWzctlUD+bvpsQCL
	NgBLztTE44qbKphtO5+L76Hk62irRWKnSUALUjhqF0n3nLMjmrGkBcB3p9QE=
X-Received: by 2002:a05:690e:1448:b0:67d:a798:40b9 with SMTP id
 956f58d0204a3-680a445d9famr1393572d50.16.1797442182740; Wed, 16 Dec 2026
 09:29:42 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261211-mtk-ppe-mib-counting-v1-1-ed2b00f6ffc3@gmail.com> <179740248271.3136.3932309798674942786@kernel.org>
In-Reply-To: <179740248271.3136.3932309798674942786@kernel.org>
From: coderbri coderbri <coderbri@gmail.com>
Date: Wed, 16 Dec 2026 12:29:29 -0500
X-Gm-Features: Aa3M54qgBXEZSv18-dWgnv9-1Nh2XKY3b761OqHMcxDDfi0L6S62D1mPnACjMe0
Message-ID: <CAMpyy8qSN3Nyy=O8vrA6CPpzRQ9gg-B82SijyPbSiJBc5xoS=Q@mail.gmail.com>
Subject: Re: [PATCH net-next 1/2] net: ethernet: mtk_eth_soc: enable the PPE
 MIB cache
To: netdev-bot+sashiko@kernel.org
Cc: nbd@nbd.name, lorenzo@kernel.org, andrew+netdev@lunn.ch, 
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, 
	matthias.bgg@gmail.com, angelogioacchino.delregno@collabora.com, 
	daniel@makrotopia.org, netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_092944_572943_2D394120 
X-CRM114-Status: GOOD (  13.90  )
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
X-Spam-Status: No, score=-3.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> Could the MT7629 paragraph be dropped or reworded?

Yes: mt7629_data has no offload_version or ppe_num, so no PPE is set up
there and this patch never reaches it. v2 drops the paragraph and names
the SoCs the patch does reach: MT7622, MT7981, MT7986 and MT7988, all
of which MediaTek's SDK driver runs with this cache on.

> Would it make sense to flush with MTK_PPE_MIB_CACHE_CTL_FLUSH and clear
> MTK_PPE_MIB_CACHE_CTL_EN in mtk_ppe_stop(), the same way the FOE cache is
> handled? At least, the cache could be flushed or cleared before it is
> re-enabled in mtk_ppe_start().

Yes. MediaTek's SDK driver never turns this cache off, but with it
running, counts still held in it would outlive a stop, mtk_ppe_start()
would set the enable bit over a cache that is still on, and on unbind it
would stay on over a counter table that is then freed.

Turning the cache off writes it back: switched off at run time,
MIB_CACHE_CTL reads 0x6, bit 2 (MTK_PPE_MIB_CACHE_CTL_FLUSH) set by the
hardware, and then 0. The write-back finishes only while the PPE is
enabled, so v2 clears the enable bit in mtk_ppe_stop() once the PPE is
idle and before it is disabled, and waits for bit 2 to clear. That
leaves mtk_ppe_start() a cache that is off and empty, and no count in
it when unbind frees the counter table.

Tested on MT7986, with every frame engine interface taken down and
brought back up (stop and start with no reset): MIB_CACHE_CTL read 0 on
both PPEs while down, with no timeout, and 0x3 after. Turned off after
the PPE instead, it stayed at 0x6 and the wait timed out on each PPE.
It read 0x3 again after an FE reset too.

v2:
https://lore.kernel.org/r/20261216-mtk-ppe-mib-counting-v2-0-9c013ce46845@gmail.com

