Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78507606A327
	for <linux-mediatek@archiver.kernel.org>; Sun, 13 Dec 2026 16:49:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=uKeAgBnm;
	dkim=pass (2048-bit key) header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=ko81lKy/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=jlGoO2c4aLrnJyRMk13+Ynn68wwkfRmR8X9S1G16IWY=; b=uKeAgBnmbOHEt2
	aH0ujRDRM7Rqzgt5gt7bHHpJc27UJPzYHvBUtwD3Xx8Qaf7ao+KR7KLNz8Syt7oYSb0O0QDsKWbz3
	AmcU/cgcf1sLtRZBYfvEl7MGvPkWWhCFCJ1I3uVFCroMBRcchn6l/N67D7PpWnFVdrW54gs/mQ9u3
	D2JjbWAAsLKOUShBYXDCnsiPC2TOCgaC4QDRRdp2Oyn19T+eARw8BMOQ4BzePuEwEW661cTLDJzh+
	1OjCEugpAtmfHxjrKl6znPf2fR84+FUdM4Edt2F9IVXXgnGO1ScXJPbTLXhvskDr3WO1Uy3eG0GxX
	2cUs4ulAKPEi/xA7jJcQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcmkv-00000005L8V-4BDZ;
	Sun, 13 Dec 2026 16:49:01 +0000
Received: from sonic303-21.consmr.mail.sg3.yahoo.com ([106.10.242.38])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcmkt-00000005L7l-1rjs
	for linux-mediatek@lists.infradead.org;
	Sun, 13 Dec 2026 16:49:01 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1797180535; bh=jlGoO2c4aLrnJyRMk13+Ynn68wwkfRmR8X9S1G16IWY=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References:From:Subject:Reply-To:Content-Type;
 b=ko81lKy/QMrIsvJNTCHulErpaZw2Nl1L/UNBDNisuNWfMKnYQpBDu9cxb3Q51xJwMJ+6WyReTmq
 mxHABwj8w+jQk3evzpc8D0+EUpHBLqu6xY0n+fdtPJdQ3xfdL/KXpYnX/56GR0atipOkYJNzmgEXf
 tvaJh76P7tfztsoiGFAMZEJQVvCcxVVXIC92FoYvNkrY4FWQsjBnAC4CJU69L6OXDMa7yQJryWNMK
 2BE7Z4sCedrPuYhps+JWLgmvdXKJvhYC0afyrymvw3SGBAZ769dc4uyinp1pInpf4pUy+Rvz9Wum1
 5PHtsUNWlbuqN05ElbLBvEI2zpCl6d+/xu9g==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1797180535; bh=zx/5GBv55GN6BXn4jAfRCrmLoXdadFSb3FD5biwYv6N=;
 h=X-Sonic-MF:From:To:Subject:Date:From:Subject; b=lWtzcXhjRAXux+pcPhk/oU8vvzV
 a419bJxqNlIIKD3bz/n0cTW8Q7zrIoyI1/ebsdiIUPF45TjQsb7ubRFjgN9BxGPM0SuruYiVjpTO9
 LgXgXquPjPxC7UD8HzYLpYJffDw6ztaDwHzu3RifS65/4+4tt52sFSM0R2ZXtgURfoUuvRMCi6YRX
 W0t+cmT6v1eYD6qxVfLYVKvGn2hsZnX1ANd7n1oeufnpr1Zu6iuZ/ioDHt4jLxiATgfRKYnz95hdB
 cKhNQ2G3GcoJ/XbhV7APUZXOJjj4xmeSahmHgqUQQjgu29PXEFt8GPQ2gST0gMKkAcTA/5wbY800s
 65gQbPw==
X-YMail-OSG: ioLkkh8VM1kPqqmi23ayJzBKfKy4cyBuu2Lwryl3FxOFo6u46UJL4BJl3Qjywl7
 KDnvnASilPGyEZq4UySfXRvkfhPOmhWMnS79WgThvYoB_y5dab27_8SXzb0Z2NWcRU96hiq43Upi
 RE3KXjw7aEUsZTdGTkG6v0.IPfLo9g43en.lpeUAo1JTxK0U6FiJcot.f8yHfH3aU7B2yhaG5sGV
 8aWqnq6gx.y1gQgedbPuiLpcmhI824uyJGZVy8TYRO3tbGQXFPM5Lq7blr3Q9XsbRaA83D3gVd1t
 8z0jvOleJCYB2iGGogUJUxtkzMHGAF6ieOeE8n6oiClayMNCN628NxTAkfy6PUo2jTyjwko9nxfd
 oAYq8WV1TqUA82HKb.AVPTuu7FX7cnb5Mk7DhJK2PshqffJSIfDvGzDhJyEv.siPwRYFDUM2v7_4
 0fVnHx_krwnEptZyAc0VosWEUWaINyTAEqs7Y2NgbzJoI5ZwfEdoR2vBdbQcRgR6YSLrhGUEtwy5
 Wd2OMhekNb6BW0q4mABLVWCRo.jfgCy9jQfJNMkubWsO4Cmb0Gcsw96S7J1IkF98nIuHNTRK1tYT
 BNPWKEiIKP7YuILeJhqm9EL5Gs6Tbx22czrDLs1gPWLB6spw_8PMVj2cfXh1f81cAyrSw3Tb9HKE
 09QW0rVi5izu4D6DiyaeFz1itUn08CKwWihSNeHmIoG4Hl_zWJPeH_UvBa.kpDHWONxZ0bxBrANG
 rzg.mDbyXK8wKd9EkdQhuJF5Ok0VjV7E0luzmoDRifKKdDSYTvLjm48Ym9E4JPaamHGRjEyNFbV9
 1A2ue0Fj790XmTIvvGr4Ba79O_9q96GbkLQn9xjfSr81oJTDNb1C4WM9ZKH0rS_v5P2GOS4f5j5A
 5gZ8RnIFRiLAOmwe6yqCtSbvtCLuMpkkkdSUI00nOBh0zM9hu_1Zma4FcyAcKRWMIX1GoZRe_rNV
 EnCB4reAx2mdcQSTA70YPOx7.zd5Jg5iD7fpXWaSS8.JCd.Ny1wJTayaMYF5LvnfvobFr3gnywsp
 2kBtUqoQbuINATzbmZfziTvzKkKLjFUqORBve.wu9pLDBUkJxCFk7sAdLlszgQTqFPHHYX6u2oQq
 C4vzv3s.MuiXoKiap9Bv_Y0DnFkniupfL0FlQQHSOJFulpgIqzznUhJN2Mam4Z6kBUXTBx4WSQS2
 eR_GUL2C1mokQRamSlIRvPhMgE7pA4Y3zAwZB6RD8fucyFfMN8DZDuoZRY9tU1ksyPZdB.ojtAEu
 ZFoiXlRJZg1YpcEEgrqRbemHQPaLB9JZmdxC7kJltkkjd8ckCLKaLmxzOdXE1jITzskRRKiUuBz7
 eiMUzG9SHPb51Nk76Jj4JHCsUlbV4YjkKuTnDqgbw4biETHZHqKK1ZUcIqyFOHrpHmMJYOMFBU3r
 PbKb8SVz_ORJx1YhC3nEEvujIlEEOk.WosRa3kQ5eqsOXdi4uSI11KzpGF0cxlGm3FDLbD91Exlx
 1oCzPTQNDROal.lebeSTUBKqsquQLykcXTMje27gG6AVGDgtC8BAYhAqN46NXUy2ek8SB01HI6pv
 kvnIsL7zVjQK7O1D79qoVhE8YqL1h2jVtPvsa0YhjsOZvCvau0ZEq7W8g1AMKCAmYtvSiPBWmwst
 MSVw4Q4phi7bcRbftgNY1cdg3TYeaEY64iP8O3VnCqQCFzXZGbMXkIhIaxf4Px.Jh3BByAw7LuHV
 CcDvTFRtPhpEPbhsQsgH.6VqE.K63NoNgPgxC6bqTWKHJe8bqWU0Qm52P8t7diwpywLHw3ksu1wM
 GgoahA.3IJ2MhY70y9fC4NYZ_.IGjMlXyJ6PonTVdVMKHqFGf5BJZIWYBHIf2cjCP5QJpnG_uSdC
 A_zTp7Qsb8mtxub6lURty_FELiBlUzVo0TDxL5QtZ.yrrc3f.J1s2.A3YCmm_JjEugI52BNI2u.k
 110KydMXKDCEVXEjkqFZl7xVZAIxCpIB0hbfCXZDebobKDyB8fA_5QM05lyjerPRb0KshRMNUVUu
 GhuEDH_FQoR0juYQGYzQBI90dt1xIacQUYfnDmVvBwByMI9dRkv8KJDpu99Ryv4DE5DuSxik3oJL
 Sjpw124_ANWShNhUpRwaU0v_bp636SUXn4Uz6aNoGpYqNw0qMOWcUBGwzehf.5ftx_P.3nVT5Hg8
 DnR340fazneQiKhuzlaX2G3QxUG8Yen8ScjV3pi4olwduFhL2EaMNwo.E.KnEPcdXIqIdQuVwRhk
 S3Gxvdr6NCYv76eiXOzFZUg9KCq3Ldc5H.4bV4RBvzW2lPpOOWU_7FlI-
X-Sonic-MF: <venkat.yadlapati@yahoo.com>
X-Sonic-ID: aac4cc84-dcb5-4b7c-a9c6-83d4c2b2a6f1
Received: from sonic.gate.mail.ne1.yahoo.com by sonic303.consmr.mail.sg3.yahoo.com with HTTP; Sun, 13 Dec 2026 16:48:55 +0000
Received: by hermes--production-sg3-5ff9d6888d-hldtj (Yahoo Inc. Hermes SMTP Server) with ESMTPA ID 86d44f48b88d5bce05bb5a5f771d69fe;
          Sun, 13 Dec 2026 16:48:53 +0000 (UTC)
From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
To: Roman Vivchar <rva333@protonmail.com>
Cc: Qii Wang <qii.wang@mediatek.com>,
	Andi Shyti <andi.shyti@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Hsin-Yi Wang <hsinyi@chromium.org>,
	Wolfram Sang <wsa@kernel.org>,
	linux-i2c@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] i2c: mediatek: fix probe when vbus supply exists in subnode
Date: Sun, 13 Dec 2026 22:18:36 +0530
Message-ID: <20261213164841.2270904-1-venkat.yadlapati@yahoo.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261121-6768-i2c-v1-1-98d51691fd8d@protonmail.com>
References: <20261121-6768-i2c-v1-1-98d51691fd8d@protonmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_084859_675306_C2EDEF43 
X-CRM114-Status: UNSURE (   4.57  )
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Nov 21, 2026 at 18:20 +0200, Roman Vivchar wrote:
> fix probe when vbus supply exists in subnode

Tested on the OnePlus Pad (MT6983), where the MT6375 Type-C port
controller on i2c5 has a connector child node with vbus-supply. Without
this patch the I2C controller takes the connector's VBUS regulator and
its probe defers forever; with it, the bus probes, and the Type-C port,
charging and OTG host work.

Tested-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

Thanks,
Venkat

