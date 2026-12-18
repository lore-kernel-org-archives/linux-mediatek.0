Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F074606A698
	for <linux-mediatek@archiver.kernel.org>; Fri, 18 Dec 2026 13:03:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=J8LbHq+C;
	dkim=pass (2048-bit key) header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=HNcJY2iG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=BdloZxhCUd3CMb/56bpEJFHr9xpw6UwL3BFpA6l0Bp8=; b=J8LbHq+C7SqFgM
	Pd0BUaHtJOMD9AfdCXP1JfOUGqdUnqHXmiV8KfvCVECSDsTeWKmUqvwcJaEf0mF1jGTdR3JQU6CNV
	YX72q7LpUibyCEmmIpfj9xy6ZZPdUa0uCprM8KhEX7G0SIWycUqHMM9Zhc8VEugtXX5paLv/nfsQU
	0XunHtlzlECZGWPze9OKyDUagPuAl+nBd5AwUa5Cr9U7JvqHvlljVDKPBJL2dmyE/iuBMPdcm/RVd
	RYIa2g2hmi3MwCF/sDwuSJOCDrgyjblsJMFM5Sxi9YjYlNnNXQNRL1oVn+u+TQgaNv2xsDkBBTob7
	W7sEj7b9LeMYqLZa5BuQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeXcJ-00000002V4n-3lGf;
	Fri, 18 Dec 2026 13:03:23 +0000
Received: from sonic306-20.consmr.mail.sg3.yahoo.com ([106.10.241.140])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeXcC-00000002V1v-3KEa
	for linux-mediatek@lists.infradead.org;
	Fri, 18 Dec 2026 13:03:20 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1797598993; bh=BdloZxhCUd3CMb/56bpEJFHr9xpw6UwL3BFpA6l0Bp8=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References:From:Subject:Reply-To:Content-Type;
 b=HNcJY2iGn5w7MWd8vePvO8ExQhKLfQk4Aqkbwt+dJ5wCNMhd/2wGWUeWGX8OdbVhQU76O44TuBi
 G+oQF4IV8lz0VvAimW9zWlsj6gIDLZjn8MAcuYIvrEpggUctsYkkf9C+kbDxiNgStzMJvrm0iFEq3
 ykCLcJ9enKU0fLcDVFqWQWDpflSp/LSIsOL4kuuzuPktW+WYStEhOluI/vXGO9acXt9M4r7anZf4e
 FFXkEQgh2ec3u2gEVp/Wd5XDqlXFb52UzMi/s3g265CnebTHT/ko/Y9owwNgwLjdUyFwpWxUQu2Wr
 GFTan65zVEhR9N8/Gsu2/UilV5ZTsxjc/ATQ==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1797598993; bh=BOasP63HaPldzYjAl6ibBUrOY32zJRQ5kfOTqr9yX0k=;
 h=X-Sonic-MF:From:To:Subject:Date:From:Subject; b=cCDI+3RWdLr1cuAujHFzRzBMYdA
 FIuyxTg3+375eOqan4Gn0j3so0WCFzz+15oOhltbAU+G8Lo/+ffDYZCgxAloHvIyfhKVXxh85/06P
 uv2SDImG5YooHv3hy/L6vB+eHobabD677qws6WSQZkbK9Ld9y+xwNIyhkaF2lNM++oess/fK7AbPA
 7Zd8H77zVLS2OFce3MYWfUE7IJUjVYn6i4wqnInk6GORpt04X+fjGIhRONzwFPOvFUmxfLEYdu9+t
 ZYxs9OmA8iQE2pJ0I7Y5KrFikS02nqghVN6j5OxdCpsmA3o4H74fIEg7vpJzAbxyk7QRkH7I1yH/2
 yGYS8vA==
X-YMail-OSG: nRVTlcUVM1nItUuXQztpy5TJTZVMtemlJG2FGxOZHADfBzQubDdBH7tEDY.a0.1
 s25OJRErOvy7UYHPEisgo5SVc7v0xVj1XJgCTR_lo4.X4bD7FagN4ZfY6.JhK9LsGI7jhaiqMCRg
 p7In0RNFDWokQXBO_EI9svjaXbwg5FSDsczbeS0sB.H.P.zKVPONHToOUeZGEXpkz.mpPjfVE1sE
 ykFuvlFg.a_PqCBqa068OCA.Ih89PRc5ghq_nFkYMMmtX2nqucheyNIFAkfO4Gb4kSPaXSIHf6LT
 W_3RIBIWNKed3.R1HCY0HptvFJme7Jn31D1xImSMYyOebAwlBUnuVPVWWDwKM.1XGOiSUgtv6i3O
 Hbl6ahrID4AMN4zWxAouXvRAT.qXeg3yoxtkDbGW5H7okJdftQFRnwsN2hZTJ7tZE98xMYjvDpGl
 0q.tlmYT0pruewDlFk6XmK5FQqGZVjVPe1UTuE6q_GzxnCFEUJJjJPTSG_M4Ge48DG1DUkn1dPVQ
 HXtIvdpWK5WQrfNO3B9FBcNPbEfhLO_H3tFaKGZpHw8vM5ejhwaSjD9SseT10N1pRWWGhzcXhpnU
 H9twQMTpYjg_kHhQh16KJ592Rz0kC3K861.fvW0lAgzS8iplSZJV3DVQS0JBB8Wk8Y.yL7Wfqaam
 usG1I997P7rE5LQEGXHARhGWbOVyCgjR0A7vo0YgKWnw7TeHL9bwJMEWi87g2eWpjy6El8HbiPpO
 ntnr0C4WIx2Nd6qqMwj2Jyq4b7dpYgttqieHE1F4Sh5Tv5VkgSMSTs9csqcAQefVkS.HGEiFpssW
 pfsxYKRwK5yHtZQTLcIr9.SN6aqi59f07vraf2pT4lAp3_l35ZzVt_TZc3TQd9FySTWTQmjT1DV.
 T8SKZUFVEACbOQSbNlJ2BqvSHXzUdVVgTllwUJEIl23DrzCg9v8McRxhtfLJ5pBE2OnVg3AV1BaI
 RBiQJzz7qsRayfvSVvy78CJgk0yXeU0GTRsCOwEpyZEhw4sBeCVTCnYOvsQHLxpQzWc7plJmz9dl
 UZY4TRf87r57TAaUubJusMgAu3ppPeYbHC8HFe4xpFItb9Z2A3toRQzOpg8kEba0GDSG9jq2N5Mg
 xYS0DZ_tkAgi3vy82UENM4I8MgFQ63gP3BoXr1ahfsFogp27rywIJYSMGSCclwDZmYUyBeDocVjE
 6KQ6PMYMJ8PpjkTOBxGT6WijFxBTRzdsLtbmUhGIeng9vDv0uNtEQzGkn56lopiCTrysO7bOq5ZW
 TgDIaX7D0JRyWwCkOawtOOmzZoJ80M.SuzRJ3ubyK.U_aWQOJlnqJFcuk6sh2UH.ATvvDDLrltNI
 U0hfyTTdfNaxHE0..ZU91wTaQErMx7yr2CeWnduSEJsksI7caV0ta1o9imDAuGWnoedUscV8bF1X
 _chU8Zy98NezTHgxwflilQJQpJek3n.xnpDT.hg_qTi5M9hOwp247MOIicf0C6jeIAsvrn9Bpm_4
 xDTdYcOdkocMeILYt1p9c4l._nWD3ifOGS_ScDa2GPydxnsWOCM5BohLGLRxWtOEV.ANAXeSC0.1
 P9xrWINzQlGM.funv08XAnNkggonXBDkyARity5DKJkJ58ZMZOMqyGS54Rvx2FqimrdpKAp5Ub4a
 w8HUjtbnMItDyEbhG8Uz8sdGCW05qH.AA.yXqGNlET1volac0YEu5ZaOzL0GrGG9TN0ccBxcHz0L
 2kUeqJRpE.Cne7DPxWqtdUcPH0BFQ8MnZHfx7jQ.NwwnHONUt4CKufQN1LlhV2N54QSKHeWY.bDD
 bo7ID0sg8W4StB8qTssjxkhFDN1lct.WUBzAnrwZ8DSHImJL91jtucuFw_H11Lp.Ny3mbH3xxsmY
 QCkLYFvc6fd4Ic8ALyOcS_fvBSocl8uOvAm82UdexTGqut_wO6P_6Zx8M6a0x3o7P5x_njzSbWhK
 S17BSXofd0UxnrqaC4nULuRS5zEIGMimaIkC0voh9TV7rlNEwgOvqq5BHgNmYuZT_K7jUGkMOh53
 .OutlKRQAMmFkc_PJby.K2yUelUAhDeo2XXkXXxK2TuZOCy186F9MpD_YTpCYSr9hXZ95O4rXK3u
 .ntsSVwXSk1p2T_aX9cyGYgqeyNmNifyyfuQvBn1LGRAR.AI4XOxtCe3iEAUFZ.jANKgILQQVJ4c
 .2.rcpaWrpWeL79TDXZOeRD8mRqV4r8IxyAqsuDsNrUiBX1QTDOG8xqzDz3YPMjidiZcxxw1wGWT
 FQ7VI.wMfcWDEvACPM1Y3eJmVi5dYVvm6Se3.FaJ5fpMKeg--
X-Sonic-MF: <venkat.yadlapati@yahoo.com>
X-Sonic-ID: f85a1c07-597f-4332-bdc5-e0ea5480c956
Received: from sonic.gate.mail.ne1.yahoo.com by sonic306.consmr.mail.sg3.yahoo.com with HTTP; Fri, 18 Dec 2026 13:03:13 +0000
Received: by hermes--production-sg3-5ff9d6888d-rrvs4 (Yahoo Inc. Hermes SMTP Server) with ESMTPA ID 4c875cfbe50d221ac99d88f2ac75a33f;
          Fri, 18 Dec 2026 13:03:09 +0000 (UTC)
From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
To: Roman Vivchar <rva333@protonmail.com>
Cc: Linus Walleij <linusw@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Alexander Letuchiy <asalde.le1@gmail.com>,
	Sean Wang <sean.wang@kernel.org>,
	linux-gpio@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	phone-devel@vger.kernel.org
Subject: Re: [PATCH v2 3/3] pinctrl: mediatek: Add MT6983 pin controller driver
Date: Fri, 18 Dec 2026 18:32:59 +0530
Message-ID: <20261218130303.1231189-1-venkat.yadlapati@yahoo.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <eW9bTjNiEGpn7ZOa0rVBfGUX5iS6jIlbFSBHKP5N4RFmW7l5og39QARRxYPqdY-N5LI5BaVb-mIlvdLly9HEoBuPot0jXod63XA8SmXqyGY=@protonmail.com>
References: <20261213-aries-pinctrl-v2-0-73445c27e3f6@yahoo.com> <20261213-aries-pinctrl-v2-3-73445c27e3f6@yahoo.com> <eW9bTjNiEGpn7ZOa0rVBfGUX5iS6jIlbFSBHKP5N4RFmW7l5og39QARRxYPqdY-N5LI5BaVb-mIlvdLly9HEoBuPot0jXod63XA8SmXqyGY=@protonmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_050318_327747_9FC57D0C 
X-CRM114-Status: UNSURE (   5.36  )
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

On Friday, December 18th, 2026, Roman Vivchar wrote:
> If you're referring to vendor downstream driver, please use a Link tag.

Will do in v3.

> Perhaps use module_platform_driver like mt8163?

Yes, it's tristate anyway. v3 uses module_platform_driver().

> DRV_FIXED, it's not a real GPIO.

Right, pins 234-244 are EINT-only virtual pins with no pad behind them.
Fixed in v3.

Thanks for the review,
Venkat

