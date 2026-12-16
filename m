Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30437606A320
	for <linux-mediatek@archiver.kernel.org>; Wed, 16 Dec 2026 19:55:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=J48CAtZR;
	dkim=pass (2048-bit key) header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=SqZgNYhj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=8ImypRcjC3oRbBxPlMpk1iiLpiY9KRULkFtA2jWBjz4=; b=J48CAtZRw8w/Yd
	26n90Afw+JXDHTZj3G7aE36LwUaIrQ5stbmpqLbRIGlyYfOWeLZGwVITihsItlrwK+SKONkOMrOsh
	ZNe7yKZwPc1mzKlbVyt7O2uEtlpvQbUNlBSbHviYOE1BBVYMIjOGY5isto9qa1dxrYB8L3sKfRCVa
	maij9sTzaeqMWYDn/xOvU22FclYh9Ng4SqC/DwB6B+4B/r42WbJhiRsJ4JsBLvUN+xc90iIZ+2paV
	+9fJTVpCx6GeZIVWNZgt3nPrTRmR0fbbvGraWO2h5qdsPzh+KElWrpsucLPu425CVHQE7gzHdZGd3
	Jy4RKgc46X2LVpNJFSGA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdv68-0000000EzmV-2vy8;
	Wed, 16 Dec 2026 19:55:36 +0000
Received: from sonic304-21.consmr.mail.sg3.yahoo.com ([106.10.242.211])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdv5o-0000000EzkM-411E
	for linux-mediatek@lists.infradead.org;
	Wed, 16 Dec 2026 19:55:34 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1797450914; bh=8ImypRcjC3oRbBxPlMpk1iiLpiY9KRULkFtA2jWBjz4=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References:From:Subject:Reply-To:Content-Type;
 b=SqZgNYhjb9effWOsXF19HNRsyAbxukuxqrsc0JEpzmp8sMZRt+5v5z2v1vTj/u7hOMseKUm6mkb
 slHDxTA84ZzagzQh/zUu6eqDp0pS93smu4GrESME1ipAcNaFuhShgH+5hPDOoGskRdWmv1V8Ichwe
 CRSuUKPDuthZ2Ct09pYkHgX5RyaQPMVlSHmJE7mwEulrlQOpyQueFIK2zQjDFCho8dMjisZznwmlX
 4LSnBDZjIbitgNCK+RdTRtGLXfL6ZkjWE+ScuPSK+MylpQJa4QZGZwr87avgQOPR94o3QqvnFS9Cn
 08Lm69JwVNF+zuqR2HJViqUGOJlwhSpjR/OQ==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1797450914; bh=IV23zo5ca/LYVw2P8qsCAxpDXoecSXrAji0xp0t3A0R=;
 h=X-Sonic-MF:From:To:Subject:Date:From:Subject; b=YH5B8b5apyaSZvverKphEemiZPc
 FQWsA4rl/ylfF/pe9i0EsWpY3WjN95Nl9HlrrpcggZI9gLje0qdw4X3gdMfS7pBk/kApEL7ivZNPn
 WHOmAN94D0DMD5w9V9A7hAzvGi5O0eAjyl9525Th54inmD5rxNAO2DKf8WD8z8fY+FtFYnJkLHa6Q
 LmSJ3WFZWc/h150r+1yAFfZLaLw0lsXOgg4KRJQRTEC/5RRKMOAWQJpBOvnFa1cA5S4Z4gr2+Zrim
 vxbgD8Wfh32DjU/aiWRSb4fa/4MaztKDHjikmjyPkvrLIuGWsdwrVmHSxZSzmtaRErqDBEvpXRgYl
 XGJ4FzQ==
X-YMail-OSG: GvfEMEUVM1kGoL8zOua1Dk.mlb1wHkeZS_XUchleb6AnE2Cgc2vfI8_qoSwvoWU
 rDNyHP1t2P84Bbt2nrYbywG1FrTHjrnLGE6R.TxCP0JbJnsqC.zN_jZykImLultOwwYHkiYmav.r
 kT5bxXVsy.fvFsHBuUbdMjdr3EHuDaRPO75DrItokLt8ypNH4X7WBDyKYfZGOKqTInnRCOSP077q
 YiXScuq6pNB3afZwVGVoCAkc5XcWvTsHGzGlYN2YRikeA7IoVejkPZm.bZPD3OLNfJDbjlv7vszH
 7ZhU0yaAPog2_PBtIQk4EdHn29H4a2P4NfyzmDAsWjzOT27rOLfwainDlU.oWu8EIMBX5TcJVfZj
 eXO_emnkZj.n3APBYQVeZUyGalD2z3KgKB73.8wP9pRAyxAy4yQap2Kdub_.ezG4HpqBf0OPx3my
 WpOKWeibhLzDT46429aUrVo.WX_6yBeLcrQqz67KsoRkKETyTU8Cp_0r91Inw9qQ7UYOFIvRSDm.
 qWbdBzOa0.2ou52hBG9oiLNIYgTPORLB8MDcwCsoVHduPJr4GJ3zWSlj5bbQ.o_p7mtQ8PfZ.OZc
 LQMuajWTF.uj9VshBtZ5DwiDFCN4nCF09YFRH6V8ulNITkZ2cQCbBpLO_X3RCBiAJuAQncY1jLVS
 alPvTCRrasW6NZTqVUuZl_9olw66Nq1i55iZVmpU7I_dSv5aHsCj.VyLkYUjW9z9XYYc76UxhqSg
 ia2qjmgnT03iCzJtXZYXOyzTA6gGPApQQhKCwRZxOi1Z4SAfp7ICD6xKhmIYEXbGk8wGpOtYS9v7
 YsQFdHcy0cQlGhhcu8xn3u74HH_3kPgJM1c8jeXpE6qqF3NPMPi.FGCFvOmKwT3tdwN8UouFT15Y
 7OSEZvanfANxocVonhAWOo8wBjZoNR283hgjtfJbnyROQrPtC9KHDw3ZbWLQIKxonnBXbHNLhxPK
 AFpSCx_I9VW7VHdoPQBgw63ygJnfaKB1W1jHPw3v.HXQkM7MAkAacLP669aAbqMB3ehHpg0jtkkF
 hjndgZybzcyCxZoIjT19OO9eGjqGr2VqfqZqVIyLSug0U.wUSgr_FHSSHPMqu.haiX5AFcQY8Ncl
 opIg70YNzE2Rx3T908FfzybvNU966SWFV.TUSgl2Z8PI9Unc8cwsdhsJQoI0B_dKQteQ5S6X9hWc
 yhBj_UWB_CDeBXVmGUUN4eMEPCjzvnWqwG9Yj7z.ptTDCNmAg50ooEB4Mes_KEtGZSBZfJiKNXaY
 n_H6tWYojnYCIllJ_sLwj2ZPhNioCv9l6EoZHXqGINShfNY.Kdo3vfC9Yr6U93H9jn3vQ7GFbOG2
 nEIsG7s0VXQbEUS8DzkfZ2PXyYM25zfW9.uA5TL_ARZZbETMHLrenA6apaUzib6hiAlZ9x8EJuMA
 I.AxCtgcLpsrubmiqqSpsrHIVoPqu9ouM.fucaTJRBC_Az2w4J3..Ah35M4YHiLwEK2Zvck_a_M1
 8BoSC68_H545MRIrm68nT7F4Jo8SUVeLadaiSSOqjUy6pNOiDuEK26DoY_fblKRvcKgH3NLoHlVD
 P.yXo11XlJ1wyHfjFdzKq1_nsuDe7o99mNmDDeUoDWZW_4C2twdTpONfs5CgqVK6KMZKS1VOwYiQ
 CPcLKh5FltWOQe3psPU3xiHARJduRwgm.XvyBI6vxxD3UsN1kd_.bCA8K2Wol4gTx1bIFXHA05JD
 Zda2j7s.LHSnkPeU3XEmMh6h0TqZXfLYe6B.9BwnxNS9Lr6.MKnIMgHMkAHcK5d25_yRyeAGqc89
 W.LiFhwJxmAchvpJftx0Kf5sNyZALBr3fbbwvhXiGNe0iRMqkNUtr832EOy8sFEyKzZixkTNVApN
 P.pqacmyv7kLKyUrpqoxXHU2OLkCT.QQpiXoa1AM6555d5Ma8mjLl2uoN4xxuBCkIToIhx81ZXBi
 pHSeyBFGB6_fTo4E3IX8Gmee4Cb4r5iDVXmNMR836ZRbX85YcDQ.hwlV25p.DFdxLXK6Ja6byNP6
 V8yjF9d9epAJO3qPrOrSI99m6dBnlTvxnQYC74EXtHWBbIHUY5HKKl23yn1doEKQdnuqikxQeW7J
 Ygxu3RQS8X0CYFqEbSW7UPBV4ohnK9KFsQJLMjIYmdEMc5NJTAX6HkRaNDgLLA73A5l.0TQf.xTV
 jbxfV9IoqFg9hMsfcgKz5DRe_QAkAjvouY6ndhmKqNZ0aXWTz2FaDpZqvZj0USkjEq8YW.3aDAHy
 5QU_LPPSJNCAenWoF.P2OrPBTT8UdkMfrrg5PjbSd6b_Mjott
X-Sonic-MF: <venkat.yadlapati@yahoo.com>
X-Sonic-ID: 9ccfb1eb-d004-44a5-941c-5060173f3e4f
Received: from sonic.gate.mail.ne1.yahoo.com by sonic304.consmr.mail.sg3.yahoo.com with HTTP; Wed, 16 Dec 2026 19:55:14 +0000
Received: by hermes--production-sg3-5ff9d6888d-hldtj (Yahoo Inc. Hermes SMTP Server) with ESMTPA ID fae152d5bd1ab498a9c9989dd9f198fd;
          Wed, 16 Dec 2026 19:55:12 +0000 (UTC)
From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
To: Roman Vivchar <rva333@protonmail.com>
Cc: robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	angelogioacchino.delregno@collabora.com,
	sboyd@kernel.org,
	bmasney+clk@redhat.com,
	jbrunet+clk@baylibre.com,
	matthias.bgg@gmail.com,
	p.zabel@pengutronix.de,
	ehristev@kernel.org,
	chun-jie.chen@mediatek.com,
	devicetree@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-mediatek@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	phone-devel@vger.kernel.org
Subject: Re: [PATCH 2/4] clk: mediatek: Add MT6983 basic clock support
Date: Thu, 17 Dec 2026 01:25:03 +0530
Message-ID: <20261216195507.893968-1-venkat.yadlapati@yahoo.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <tXhSn7llKV2eNi4VbDRhWusJs2wZ4fa6Q-aADtfxhf1FO3RL4iRJcjXXFpDPcIrVZT9zux2cy4ZmheYm5NZ0VoJ7F-mx63EgYTtjY_JsSOk=@protonmail.com>
References: <r1C4oAZOdlJxURoBFgYTWowxqaLFbq73QyXk3-KYmrvg2g2cENK74vV3LWbEQymtPW3s26YpaikfAhFtFpVdYR5OmHK0yf0oB9T-Fdr6mdM=@protonmail.com> <20261216193252.855398-1-venkat.yadlapati@yahoo.com> <tXhSn7llKV2eNi4VbDRhWusJs2wZ4fa6Q-aADtfxhf1FO3RL4iRJcjXXFpDPcIrVZT9zux2cy4ZmheYm5NZ0VoJ7F-mx63EgYTtjY_JsSOk=@protonmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_115529_425807_EFB6E620 
X-CRM114-Status: UNSURE (   8.07  )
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

Hi Roman,

On Wednesday, December 16th, 2026, Roman Vivchar wrote:
>> You're right, the comment is wrong: mtk-dvfsrc exists, and its binding
>> takes this clock. It doesn't support MT6983 yet, though, so nothing would
>> enable dvfsrc_sel. Until it does, v2 registers dvfsrc_sel without its
>> gate, as MT8196 does. Once MT6983 support lands in mtk-dvfsrc, it can
>> become a normal gate that the dvfsrc node consumes.
>
> I think it would be painful update clock drivers with each peripheral.
> I can't tell if it works, but you can say that DT needs clk_ignore_unused
> in the commit message or add bootargs property in the DT with this kernel
> option. Perhaps someone else has better idea.

Yeah, I don't like touching the clock driver for this either. Two
reasons I went this way:

 - clk_ignore_unused keeps every unused clock running, not just this one.
   Booting without it is what found the three muxes that really have to
   stay on, and I'd like to keep that working.
 - MT8196 already registers vlp_dvfsrc without its gate, so MT6983 does
   the same thing as an existing SoC.

Should be a one-line change once mtk-dvfsrc supports MT6983. But if
Angelo or Stephen want it done differently, I'll change it.

Best regards,
Venkat

