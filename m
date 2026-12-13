Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F2AF606A31D
	for <linux-mediatek@archiver.kernel.org>; Sun, 13 Dec 2026 09:34:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Pp36HkmN;
	dkim=pass (2048-bit key) header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=A7frNsl4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=5EFQfinBI2DsQ1ZQWGbpYJETC8Y7k/C6lNLHi3WjYzY=; b=Pp36HkmNvTo0tK
	fQ+bgnc2ADwIpbzLhx0wbvniy36vCxiG8tPS33f5lnKjDrO+NqOoux+xOuWzoBBK0hO+FcbhwF76v
	o2v9bRMoeZJwebvpMllS2anE+LjnY6/hGRfcpHYJfGpcFRkyNVtOqKc+s68AyixM41mM+07GNOWy6
	ggkLq/ZMGJWNwXsCXNkUn31DvjUtW9IvD2SSrOtw63KCMz59zNWcjWRGOPV7KsZN38beGkP/byPYU
	wS2kVIdFv++YS4I6YKS1TV3Ctk3yMPs89aAqbWcsX4ou6aq3+gvZydM1r/nen17fiL2/TCUPiULKD
	Us14jjxf5jxsZ5Sahkqw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcfy9-00000004Ruy-3DKu;
	Sun, 13 Dec 2026 09:34:13 +0000
Received: from sonic303-20.consmr.mail.sg3.yahoo.com ([106.10.242.37])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcfxm-00000004RiL-0r1C
	for linux-mediatek@lists.infradead.org;
	Sun, 13 Dec 2026 09:33:51 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1797154427; bh=5EFQfinBI2DsQ1ZQWGbpYJETC8Y7k/C6lNLHi3WjYzY=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References:From:Subject:Reply-To:Content-Type;
 b=A7frNsl4KmsF74MEtMSZTw/lr1DaHD2H5D28lMsRnIbXV4hnXT65zhiEH4zZX6v4mbZ+43TOV6+
 b0jR54RF1JzYtcPUnXJd9gJ+kVXfr69FH3/v+ASC+Yp7KliBX8zpChI1j+Z8G/sgZe5TRSjxPKJ0b
 V6V8Np3HF3b9thKX0dYsIaK0sDLB8dQ9dBcpUlAvNBMo5Iolcuf7BGbOtZC6j4ejgAzPTjhIGFS62
 GzKGcHLxr1zZwlA3Xi+4jvaNUwM20cGum4qKWkBrJWrr5emzrnGSA0xt0VSbK5MzFORzQsXwzxjWo
 DDDkOn3uzQ8LVlzKcMYF10iUYD7qN+xx6C6g==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1797154427; bh=DSACPDS4APpG72vY9IbL9H2VuJgx3umxvSHElEvs/oN=;
 h=X-Sonic-MF:From:To:Subject:Date:From:Subject; b=fupnxdQe8crooau59ZcsBCteqYF
 QyW2XA42urdGgKYc+PdlG5J0HVRGM+JfJYi1gt8V6SICxPOXma9jm37W1HWnvz4H3ikG0K8ZVXu+g
 8UkT+bq7kev7TqRqykW7uNiLI7dyq7tOJhKVKiG0vHjewzNzWMsPtDtJIjj+MLsalfJr3ttijwd56
 US5YqglbSP0ukdm/eVsqbcxDXCIYYhJQz+cQ1MUEaHCkroZUombWyotnz8RbgVPViDbkOHlmtmXla
 jb3FUP/963sNtTTue0rwsWN3sqNBnuX6BYEIXwsGQ4ugoR43QkJJD1HVAUXCqhh26k9DTdJwBNtp1
 a4iPTQw==
X-YMail-OSG: mT2WTtoVM1lN67ROgTtErtGt58fgfWhn7S5Qs_EqggwdMSDOOBASnIlQmvi82bU
 LVUSY45JtxdpCylg_xx5klucZTCDXy9k1NvYB4UQApVqC9xoRpEAgcYBc_UGV.UAOaSvTMn23VpS
 PcOHaCkyynRmWOkU0vKiNsyV.P2Xp.E9jEDLqmqXBPywY8C8gRv5IQu_6Cfsu8srbCPR4jmW.3l6
 4AdIc_pdjlnGFpZHz3he65rg3q_EK5GnP_f4ATXcW6s8lwu2SEa4e0r9skwjAjlKtUGzvDdeIAT_
 v.ZOil8h7fWXbNMeY2R1vYFXJ0fY13ewiIWM787WNTKHDAAecZYiW7...FLyHI5jvzX2PR0nib_I
 kiO0cChLn15kD3iJfHc_pMn0vpdprBe3o3uTM5jTH3x8CUHtY51PA_pLTMpiA5effjpcEqo4NB6B
 NNe6qHilIOffC_WsqpezlsBKnuUjstLLp_0UzDVnBgCDNMxnv4nVD.k.DoF5rbbtRGkcMS5zHVoI
 0tOsu3hSB.lYm8Z3sMTMTk6JVJhI8zjMSRyykoF.08qKkFfiOtXxx8.9k54.vYWddcIYlNChbeVq
 aDvGAWtydZcab1VCcZg28Q7C5517CsShr_dYlmxV7vkfm3dQuwc7wht7gIBJQgmkYvLGEa1FSK3O
 RqKVdSUs4k33ar4nwlaRjrH5LtMiqFLxQkJV8F05829oMWwbIhOkPp8T9Bpm2PAwom29QTvPtIFs
 vSrPXW4Jnpm1_ic2MCmUAZ5T4zIlmImArQYjwXumd3ePTuMZl.tU3I7Jswcz2M_tTpRiOWhv0JI8
 YvvcGqu9Oh1Ee4mFXnic8tOyCykC.hob.U8fdD2ZpedHqhveOSFSpPWFjhhcpz_YxwhC7WNZhK5O
 rv1qCwS_AnNvyq2d556xrAueJIMss4t2C06DF.VB7siW0tlJIz8yzz_nSoAOJXUiqLGK0LhrThU6
 XMFEsEOs8YtPPVADI7IbzW2NQtOwoCxNProNfG1udRPqZdlWzjBOZmMFWqADYtTtDN0sgCu69W02
 r1iwgwTuNU9JWP28Ny4jDZIGmwpUN_ThBuXs4wfBSOOhrSkFxwFM63SuSZEvt2h0K.KLbb9Ech49
 MznvAkkFUAnS1StMFFa.PvrzQkpIW5dzecHxqe2CIqMPAzNYmIq6.oetS.0om8Nxzh3TrUsgTB5v
 OJXS0Tm43xQ7BhdAUDzQCxY3NrvjhN7dE63D4FjvtIlL_iuN3fbyAosz2zfwXkzT1BcSesWfXeMN
 b0gfjaoyvu6p6jPzlaNVPvp_HjDFEXWnsiDakut_OC2vgST1Et74U77yEwpjirpl.0S5UXKiJMr2
 ld2E8vDNerjRiq.rIflTy8dAztlnKkWsK_5T9zlEtLbVJ7Rk3Ev.wOJQKDwtQYgRq_OTyk8_I1Wg
 cjuOsenR1b9LIvZ01eGhcocugmH5RAs5eU446NCCeDISPiuSuvxXY.0hp1Fquwwe1fkhr75s6qAt
 Pn3zQyWwXqN9r3GsjdEL.tdTfoYtRqxg122KzAVA6nDLSjzgfS8da3WRBfRlO7nxvPVg7dM.kylv
 PyEm6077wAS7jfdj6VwQ8zv0iWMbAZu2Avi8o9zfWtowgRDx5uxQAppf8WBo_R5Ixx6kZx1BrqGJ
 5hxm6SmpZpFI520w4XsgK1GoAnNmyNj8.RavNUbpVxL0uD62CQ6tiiNXSRKf0qqLWQ4GzhDRYRSG
 ctVvhRd5rATrfP5lkubpzXHez3ebLYIdh6h00s.93MsPlyKQGrsYV8gxcmWZRxrUIi20dID6Sjeb
 IyAkGFUSW.SpO1VzECyENO8b6pY45JJhJ9PjgOLZ42.wXiwYMY1HHlw9lDYQFRgmqspI5ek4_w3i
 tKhP5xvZfTnnSwSTIB0C475t.B6nC4DC990x_zJTrzyefALtQ8PmH3txvSEFkRiLJRA1jNqCwEH9
 tx8qATQS8by0k.6OYCjZAQcPicrOs38qK2ql3__kk9NjP8FUUnyuCPLY4lSF.MG33Lk82gS4Xk.r
 pBkF8188P.SGZRqpEpuSNfA23aiG1pBgtexEDGJEFJQIYl0BUFuxxRAY9tcMyddfvHCGNc5OqC.B
 CLCsA65OCJG5ViXPsFCJWFQCd4Q4P1qxmzLTmNUh7NhK3b_pMnmyNGSNlvEq04Z8iZkhJrvcauB5
 3rv54S6rFnmYZhOhk0SW5V6t954oI9F0qk6urlO4tSuBVqPxhAJQGYVlzZuufaEUX.1FSfkcRx1X
 aKJZWIDIOWyaA9ODYKRwU7voTK6UgHhTO1YAOELxIMkGJ2wVry_TnislDpw--
X-Sonic-MF: <venkat.yadlapati@yahoo.com>
X-Sonic-ID: e3c1edcf-abe5-4974-af12-e86338bfe244
Received: from sonic.gate.mail.ne1.yahoo.com by sonic303.consmr.mail.sg3.yahoo.com with HTTP; Sun, 13 Dec 2026 09:33:47 +0000
Received: by hermes--production-sg3-5ff9d6888d-pz7qd (Yahoo Inc. Hermes SMTP Server) with ESMTPA ID 0ea24f6cb3d648deb4c18e364a5ecd26;
          Sun, 13 Dec 2026 09:33:42 +0000 (UTC)
From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
To: Roman Vivchar <rva333@protonmail.com>
Cc: Chunfeng Yun <chunfeng.yun@mediatek.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Vinod Koul <vkoul@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Neill Kapron <nkapron@google.com>,
	linux-usb@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-phy@lists.infradead.org,
	phone-devel@vger.kernel.org
Subject: Re: [PATCH 6/7] usb: mtu3: Support VBUS sensed outside the controller
Date: Sun, 13 Dec 2026 15:03:21 +0530
Message-ID: <20261213093327.1123580-1-venkat.yadlapati@yahoo.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <8ijoRCya5a6Ui6CO0cAqEi1rmh8EvrWV1gMYvhs0EnL1Um84ZcnJiI7j7J5h3IXQSvpiXqemjk93VbIDVGP6TeMqtuUlSwuFICyjjJK57cg=@protonmail.com>
References: <20261213-aries-usb-v1-0-6760cea7bdb0@yahoo.com> <20261213-aries-usb-v1-6-6760cea7bdb0@yahoo.com> <8ijoRCya5a6Ui6CO0cAqEi1rmh8EvrWV1gMYvhs0EnL1Um84ZcnJiI7j7J5h3IXQSvpiXqemjk93VbIDVGP6TeMqtuUlSwuFICyjjJK57cg=@protonmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_013350_442796_9E0736F0 
X-CRM114-Status: GOOD (  12.14  )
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
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Roman,

On Sun, Dec 13, 2026 at 09:17 UTC, Roman Vivchar wrote:
> This is the wrong layer to handle this. Nearly every mediatek mobile SoC
> since early mt67xx (and even some mt65xx!) has this exact issue, including
> many MUSB-based SoCs. Adding workaround in MTU3 doesn't fix the problem
> properly.
>
> This should be handled at the PHY level instead. Take a look at the T-PHY
> draft [1] and check if XSPHY has similar way to force role.

Thanks, that makes sense. I followed the MediaTek downstream driver,
which forces VBUS in the MTU3 device MAC (U3D_MISC_CTRL) for this, but
I agree a fix in the PHY would cover the MUSB SoCs as well.

The XS-PHY has the same U2PHYDTM1 register as the T-PHY (the driver
already uses its FORCE_IDDIG and RG_VBUSVALID/AVALID bits), so I'll try
your approach there: force VBUSVALID/AVALID/BVALID and clear SESSEND
when the role switch sets the PHY to device or host mode, and let the
OTG mode drop the forced values when the Type-C controller reports no
attachment. If the device MAC then sees the session end by itself, most
of the MTU3 changes in this patch should go away.

Is your T-PHY patch going to be posted soon? I'd like the XS-PHY change
to follow the same scheme (a per-SoC flag in the platform data rather
than a DT property), and to point at it in v2.

Thanks,
Venkat

