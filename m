Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9E4A60A2604
	for <linux-mediatek@archiver.kernel.org>; Fri, 18 Dec 2026 13:01:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=be67l2e2;
	dkim=pass (2048-bit key) header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=pojF7VUR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=eH/ulOMUZg3h75VLJpf5NyI3SHMjQnKhv3brufGwRpE=; b=be67l2e2xe91w5
	ytoJBbvjZ1I1VSJjNWka++36PKOvIRkhBsAKMlaLSPDwW1SayOTWSAADgZWyf2JKpdbx8NILpIebB
	m+D8lmfOYeZWIy+6glmvP7w3fWAwci1fU2K2vLb6VbXMYy6TnXqLgAxTM2AH/VELTtbvEs+/ATF//
	SHwtWYKx+l4k3ypG3rqxWaDy1bI8XCv+ItLDNJDw0viY/28zIJVJke3TURigJh3wHRGrdfO8ikGMU
	4rsMmcdGB5TCbUtok+YaeaPj3rGfKyBbOuGR7HRH9ShJFKokSuWEJmXPweTzJb/mAayw2nY46JXms
	9ywlHtzwd8sD3/QI9eaw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeXaW-00000002Ugx-1ipP;
	Fri, 18 Dec 2026 13:01:32 +0000
Received: from sonic311-20.consmr.mail.sg3.yahoo.com ([106.10.244.37])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeXaR-00000002Uef-2Zt3
	for linux-mediatek@lists.infradead.org;
	Fri, 18 Dec 2026 13:01:31 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1797598883; bh=eH/ulOMUZg3h75VLJpf5NyI3SHMjQnKhv3brufGwRpE=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References:From:Subject:Reply-To:Content-Type;
 b=pojF7VURHSeCKOrzEBfAw2l5N7ITac88BTHVzr56kbMhjJvZ4xPiHJluKrUhLuXSgZq399d+INz
 LU1DCn2O1xcx5sgMAi7CsqrkJnHVFrk4acQ3P0z2THVVzTOOuCqmX02T0+Oh/eqgYT2Sy6q1bkWFG
 NlgTAI+fVSe6J6RXYmQ0REGgbn4ZwThiASmLO96duWZ4cFbu2Rs7Jvlk0OOoKs/1RDZCjdYJTIYcO
 Bn1POT9OFkmHeWSLMpoHkRqt/ey4EaW3aDZx4t/jz7UkYeIpY55S/801HpMHM+Ap/Si2n5yeDKqwl
 zKZFLGUgK4UtQTc7q6bHE/3I7mqLMBDCANXg==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1797598883; bh=keD/k3iY0kicaSQcwFUV903qvbddgRMlgNvRfM1ef6w=;
 h=X-Sonic-MF:From:To:Subject:Date:From:Subject; b=k6QZl0nDhtG8uRewxUYZJqX4b0m
 +RTEsk8C9RDQWIDBhf2JdUVQX0GuXTm9B/ipx0hBEa0mKXxfcegfNkyiXYYnyaaaCIoju/A7SNTRd
 v1zmgiR/iaoX8G4NYQNwkJ6o5OnCAWsfE345+jj4DXNCDsx0I1tjBSgqAfHnCMwjvn8xhaME7rviz
 H2HS6T3Lzcp7v14irWzyxEoLOe+ih3yawWrIlv1qsSbvd3huKhljlmSflLJYGuvMxBPZccnmXgWYk
 sY9m+DYELVj4CM7yVf8RZU5oLlHkzAJ98vfW3Yjv9yoM7ylGP1iRa7lS5LybKaavaYL/Jp3dnraHk
 T/nWkVw==
X-YMail-OSG: xOEIxIsVM1muuMgagaF_W_hbo2SvMUsEvTyUONo_wJdZhL_bqZd0dB6.j1D5gex
 sw6DjdOtyBBgVXxtqWYg0VZS6C12JtTE3GyiNmuu8lS1CeplD3x7yuLfkhSt2VA8ka399QX7nvel
 wUGw11J_jFB6Cu6BRyZvc1.mpiOH2UBBrjo4BXOry0O0_D7SjJYrVCoh6YdYpmZKRhAk.ccEXQgv
 _uF_xNKgub69FLecnW22goXy8xWnH2mwLBaYtB_iv2268EwktXeBNTU.QQnzy96ycreY8GSwx1fQ
 B_fwPyx6vjpndyDFTK19wY_cfNSgd47MiOGygGt.jJXg69NIeJdfny24692OHjCgFzYlG6bAF3ST
 4dA8VUSjD_ihNml8SCdXK.lloFs9zKXyAj30CnkkUmmoaZQrZfhPEWkdyWJU1LFF22ap6SloJa3H
 TL7LmKpg9ADXbDks1mX4BCt7624.zBCDv33xXuuX6_XmnmXRCTSiH4ICg9LaOnFXS_I4Ds4nm2qA
 PWEnJk0ivLXFZNiRF2NHcgvlfZIl2brPO4jksAkqAE1vadbtT525cjdCPRbWH7HiDTZJ_KWAGN6f
 cXp_zxlrVvKUHBu0qpC42S5_Z_3SGe7AxUP39HoqdfUSH4M5WhXymdkcsEpTlqFXADLeunu2NCq3
 4YoXQ4spbsErwOFuYBcAEGiPy2Y1uRtm06pLIIMqoaMlOfKFnZjvNU09dM.jzuSG5aQnnCZKIlGx
 CSXkcPc4fkTiVaqWV2up0OZblVDt1RRrKVmymM7xarIxc11kbylhgHO5LvJx38o_pFkEMNMdT6UQ
 nMV2oFPPy_YZ_7dC1KdeUTrOsuU__3fEyY4vW0BgNtZdySrdPiwaKoGK6vNnDCPWyz7I7kVRN1rQ
 YPoE.UcS5o3p9BHTmbri_z2rqmS4nu8gz0_QZdVYkQZE8MlXIeYv.D9Fxp.EIv3sc9STTDFXsslR
 qwHlSlMcxkeXpjPFwweiqyWfKW1daGTM4NkC8dCs59kNCnl3Aw7fIjBimZEZlqIvB3krnppmAJH_
 Lr6ypxv5HBOBAmd8YyBuvbhfe3P2cTF.b6yKQmVZlz.WgkNr.1N.pJgFg6iI9piWBfg2fTAd27GW
 JJRztNAG589XlAf4Yx_phyrbimqMbn5g07s9Jll8Zw_mbSaJGmfD77PpJ0bCSmUmwYP41upIz86g
 3q4Im9Kf2csAhTBTtHxVSYzn7pxzXZGG63cowOg0DwrSyt5dFxngNF9eZyc1tgNK51TsatQMB2.Z
 BHyXs_SnNmVaFOh98Siq7mJ3754Ru2N_y8ktcg86zCX3NP.KcYVacKCTxMbJTyMcqjCIMIq7qz6p
 ckHMRYTbrZX21AMTb33j.jzG_ewtOdaU_hFQh.7PMfw_VU15csHtogB48TvQ3jgpt5N2spl1Ia.B
 P_O7EQrSRSOEEfQQCIwOaLYEonOG45aGTBgUmBhnVpk4_1QcL_JVp8RyhJkK4uwEdI7VlT6xVVJU
 OMX7uPdVLIJvNZQi69v76YpHkm.bMOdbo6385CRfmFBEHjeWc3nAmVNIDjhlzgdrWham2U_38geC
 r7SE49zW2NlsDpMzo0henrqyfw.pzPkExver4BZFtb6oDyS9M1JYEJS0oOUhvytKemTzExD3_XuF
 tnS7ar_AG_aYJkhCeyJFfjWyxMLAz7X3GAzYWq1ipnfbIo0sS7wwaouIqnyJsW.2yH1KQHfFzqfd
 4nGEj7COatyaTAK1hwBJ9W5EGhHxYOEErtmoMFPc8H_5Ody3p0Eoue1iKnqqLuPOjGHx.zH8KqJL
 iyqx3Fsx94ppvbdSJBrjZNM6oG8rDw5_slMlkHSCpJkrrUIZo.Zhic3hVgZdDSM5e3crZ3VHYGoM
 HHdvn9cndhr1BxxxjV23qQeuclVn1yN3hxtvMSKiOD5px5UQchhddXr8qn9gDDiLcGGwZHEqKtKA
 WWYUQ6VHhWl3sMFdmRkWzSexGN4yPmoBKbf2F9hR9lkrWUevWj4bHEHi3Hv.ZhglFDXCfvraSaUV
 14ebq0h6Mt1uLTKFUnmGJf6iFOg0blM5Oecq38WzNL3K.GhU26ymL.v4.0IzB5Qh4TGPo1o5f6S7
 YpkFahS79cc2pX6ChI.PtAwA12i.OOVo.pYg8dqWDn5nPvP.DSjwQAsxEAWWLmPs8vHD7jyNXJJv
 PmnNmIj31.xGI0RkXwRyLVQWjJMPFzhyJq3LTVlzUvXL0BbUsgveg5pMCB43GN_hs3_LoTlKUxdW
 JfOamH5OSUlaqFXDUVo74oWs-
X-Sonic-MF: <venkat.yadlapati@yahoo.com>
X-Sonic-ID: 1a78efeb-a52e-4aac-add6-d9a2e3032a9d
Received: from sonic.gate.mail.ne1.yahoo.com by sonic311.consmr.mail.sg3.yahoo.com with HTTP; Fri, 18 Dec 2026 13:01:23 +0000
Received: by hermes--production-bf1-8768df57c-c67h8 (Yahoo Inc. Hermes SMTP Server) with ESMTPA ID 2e31b7d2e294bbb641e085a768fa7acc;
          Fri, 18 Dec 2026 13:01:18 +0000 (UTC)
From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Sebastian Reichel <sre@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Chunfeng Yun <chunfeng.yun@mediatek.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Lee Jones <lee@kernel.org>,
	Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	=?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Badhri Jagan Sridharan <badhri@google.com>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	linux-usb@vger.kernel.org,
	mfd@lists.linux.dev,
	linux-iio@vger.kernel.org,
	phone-devel@vger.kernel.org
Subject: Re: [PATCH v2 01/12] dt-bindings: power: supply: Add MediaTek MT6375 charger
Date: Fri, 18 Dec 2026 18:30:59 +0530
Message-ID: <20261218130104.1216256-1-venkat.yadlapati@yahoo.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261218-neon-chihuahua-of-freedom-e71b7d@quoll>
References: <20261213-aries-mt6375-v2-0-622da5156ad6@yahoo.com> <20261213-aries-mt6375-v2-1-622da5156ad6@yahoo.com> <20261218-neon-chihuahua-of-freedom-e71b7d@quoll>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_050130_315437_A0A7657F 
X-CRM114-Status: UNSURE (   6.34  )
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
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Krzysztof,

On Fri, Dec 18, 2026 at 09:25:56AM +0100, Krzysztof Kozlowski wrote:
>> +  interrupt-names:
>> +    items:
>> +      - const: pwr-rdy
>> +      - const: detach
>
> Which pins are these? Look like internal registers...

They are: two bits in the MT6375's own interrupt status registers, not
pins. In v3 they leave the binding. The MFD driver passes them to the
charger as named resources, see my reply on 04/12:
https://lore.kernel.org/all/20261218-aries-mt6375-v2-04-reply-1@yahoo.com/

Thanks,
Venkat

