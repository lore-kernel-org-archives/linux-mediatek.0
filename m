Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8ED3606A681
	for <linux-mediatek@archiver.kernel.org>; Wed, 16 Dec 2026 21:15:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=15lI2hCe;
	dkim=pass (2048-bit key) header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=g5RlQr4D
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=5hZRGumFGvp72Jkzp6uaa4PkGqO0KlzPDDRIjpZ6JAA=; b=15lI2hCeVvUdij
	iU4m0y4aOhlEMhcQwChYEA06DSUW1UKzjurjuNX8KF/8F0EC2IfIz8Mj1ZYajuvBjxyEBJtwvuVOe
	3zn2e1f8y0VoZtqE+PSMyJMR0CaDGJgiNnOu+URWVovsUKCORWfzvW05I1Z0x/uEXG/xcfWJ17Ql6
	NRAPny3C3HwEG5oHZyIVSteV5TK4ebnlPc2B9SXLHzrmBd/N2PfSFNz6ChnMNS8hIM5Hc97VRFfTr
	J51wurk3yeuV5w0HGSv84qqkoAQZsFKxJV8Pykto3b50+DD3yWCJxmc7Hp1//ogfmk/u837Mjq3M6
	grt1nI5okDg/FeDe7Rtg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdwLA-0000000FCog-1GDQ;
	Wed, 16 Dec 2026 21:15:12 +0000
Received: from sonic306-21.consmr.mail.sg3.yahoo.com ([106.10.241.141])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdwL6-0000000FCng-3qt0
	for linux-mediatek@lists.infradead.org;
	Wed, 16 Dec 2026 21:15:10 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1797455705; bh=5hZRGumFGvp72Jkzp6uaa4PkGqO0KlzPDDRIjpZ6JAA=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References:From:Subject:Reply-To:Content-Type;
 b=g5RlQr4DYFGRA3Vq5lvXnpuc/emhQYss47lQjnQ7TKHrHug9wmDMIGoWOfGBa2oa2fgVhPDtLG4
 pJGprwbiYX03hqb853oncJWfGzapdc5VgYsaTPDwgLSsPFx91O8Cn0cVbqM8fVl9GYuThl6wXTQY4
 G3MgMLsUe2Dc0SaI1YGmtXfQkSjL7g6sbWBfyb36udQV0vVngbeZDkOzGvQ9RvQC4aBSI9xRrqWuc
 0l5meijM+de7Y4dBrO+JnAy+2F5EdI2vOZEHRZ1CFkzDkCwL/+g+hNR2STBBmSTmY44LSWkTxgBW+
 WTnmpkQqKzUzO3hj8v0SF01M+1idPYyW8EgA==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1797455705; bh=LRKzW0l0MWByuem3i5SFtL0ho9ozP4hCuIoXnZgsXEH=;
 h=X-Sonic-MF:From:To:Subject:Date:From:Subject; b=n+AvA4ZkaXe7BllosUYW4LlETMt
 5TgAdSKIQ5xoryEZ3DEsTqt/Rhnwfp5RpQHQU/CxB9p6B1a+kNBwD+/x5X+32tvKQiMfJasodL6do
 AmlvQhHLyy25mbvsubhWimoZ0AD077uGKBaEBbEMxpQegA2/MH/fjjHz7utDwb5rWeO3zpOgybPnP
 Z70nU9PRmw1gCnMKCumq1Whz5R+Ky1dxx5OF59xafHQVnLLjTUiD0j7/DxhGF9OiDHzO1RmvA2pFv
 Wnf25ZC6RF8yqDLaHQGCmv3bHFjktfZ2nJaWsSdUC/wwj8mxidGQ6vGIwC3HLtWfCT1TW1iFre4HW
 Itp4Rtw==
X-YMail-OSG: x_6qQ6cVM1l7llUcbjfssyuS2ut82.3haI5LpVaQF8WtZnaBThNqqMMhllsLQhj
 o7YEW01KsBHWqXC7FziBi2it2T3SN.48EOms9mIAlTVsCyak0N5ifR2z9UGTh_NIcdnW9ey7jvj.
 Scur4hY9ajf8i.Wd8zgSVNqiuf9VvIG_QtsylglXr17ilbghgUfElSkWBwtpvaknZWahni08QyWk
 _LfUp8GlRcDzWHehquksdJlziVo.rw.p8DN8UgpRGhGjhmr1dm58cJatDkNH0vLEt1C8yVmay7eu
 CGN96TPbEqpdmTyAoR6jFJ7720Q904HZivkNAfmDaxiJDqS1Kc4d4tYEqDj7_6jo7q3WuuDrgsgQ
 wd0hVISlSbkA0u1l5Kau1e1.7yQhngl2wwtdT1FY_naMTf4q_vfRy0V3QH8yUk.lZa3TrHFlixvi
 KBURgkjfA8yUwCaLrfa5VdIM3X2_O3CdK0ipJy7JEFHceUnVMzkd_BRrZowwl.ZvpXh6DGr2OZ1Q
 nAeRU.nhrN6mGEjFhw0tnpYnh0miFZZ7rpf7AIQEzxVp1zfllNn.SSI73Ks9X3Sy4UCTvks8Po7l
 xIBAo0D0BihUdUix5_TuVZ1..IrjKVdfq_CkkoRWztXMktGeF_NQRzwQh3yAfO3P.KSU1xycU_AP
 jwo9_5yZFrctJhPTJVx.LmzlWpK7S.Pbw2cCBGLkQVF_aqsdUN4AQ._2U53FOyqGXthOwLyw49oA
 SqrHLIGla_O.jR5XIQgnIJsNPTh1XgD8M.kJRuTQg_QgEM6xVJqKnIb0zq.8OuLIN8Mx4X35PiYO
 kuU82R7Oh2WGCL3q_7pFJCaQ9q5JnYHGz55yQE.T89bayjp2KK042fW.sxtZb6tHl2qstYd5JAcb
 woJxJCZHq7fJg3g7ArcUUdGlJL_UDymotvl2QH1LFfJ8Y.HgquNwkWWKxR_KnH9JX4bum.XCWDne
 KHACpeM.4TG5ND0levi8NC5RBMeOoj1mdyCuAe9fIvrjlzBm9tTE_VmoykiI8.NJ4mYprntvfefY
 SLU8sUR1_SCAxabkjIHcKihxKOzYEYlVhIwhPheOGdiQsOZ97hfH29oGnYOFbzN2px9WJhqCIdGn
 fvgSvngnvvR_fo0epglCBJNFCVwWP9VgEkkE56T6JaA3CoxMXjVcMK7qXmiXiB6ZoTM8WAVARwA.
 X6oxe.EMVdJ315nR4JWNYjpavFXyn_KaD9XnSdhmg5ADwxRFZlpfyXwq92OxXKFe6KS96jBjjWR_
 CfHatyyN.eyXIYvyKFLMQ4eq1wFWRpnlin6LeuYZejxRHb5bQpuiQu5Sx2I2qm_idp4O6h3mBSw5
 WycQ.2LF4sBu0s8ixyjgaVlJAd.iXAaEv4cCj4xiNxHRd4AhZZ_74ZDbGzKdKxRouWRskaWPNGz.
 aaIKppFf_UcoyUSv3_7ZjL2BtBFmdWwE5ygqRUZv3ZKjkbljBK9jtxd1YlNsFEvtq9kMTFPfTV8f
 hbq8xSXlu8Nn.FxyYVDt8aKJFqG4_5aNHF52CTiGAYGQAjg1XezXue8ICxb6gb8II5uWuuczEQPU
 9UeQJk1PoVhedApoVBohRwdu7La9fMuJ8gwcf2Bwz4rb6v2Q8smCsZ.vGVWU97w_itukPR8Vs_99
 BYrHEpdrllnR0GRHNg_5cSE1n9N2egJN27DrHiCSaFqHMEp9Tx8UDuL7N2e6zUqP.TYZSBPUXh9r
 x3Kfk5q7EUR9yOqOLkkqe3VfxcPV3sEDZaWXrjInzGAKZeXrUKfUhEgA5rWgRKRhRoUSKU_67Oti
 yoj_LJrOBQvhBY9QcZuPPNxM6vgMvZRuqo6ka3y1WkwyOto5n9I0fJDesGQt5CHh1XWcwiKwJuw4
 FfFGxNnCcUrYwr17E0uSJVzNX_K_9O2qFrFsk3Z0TS7yf18WiIJkKDYDiiqCEh3HbNo2bE8wyBtT
 IaSLPYbaVZryhmXu11obSPVoFq8l6w7BfIQG25uRPZFba32BzWlvn3pEqp2KCu7KuOgYTOZueMT1
 3R1ojYsKLB3Rifo01_PYuhgdNGq5MsOvSNB5_qqJDFJnpo.g0G9aBT7miNP0jy_oDML1e7JHV3OO
 0gLJv2bVdtmXvhUqhid73z2houlMjlej0f0yDtMj4Q8u9Tb7DQvvD7DpbCfZGARDEQlOZTnbJ03P
 MhWUyyQj7P1uGtnlU9_D5FR8icdupGUesub.hP_TjyhW_DWrAeu_KayjpqbRTw_vr3VbrlYsh7aq
 pn0X0p3TpTLutFDelDqfAHzSH4w--
X-Sonic-MF: <venkat.yadlapati@yahoo.com>
X-Sonic-ID: 44b46036-4850-4b3f-af14-a1029e6f6c7c
Received: from sonic.gate.mail.ne1.yahoo.com by sonic306.consmr.mail.sg3.yahoo.com with HTTP; Wed, 16 Dec 2026 21:15:05 +0000
Received: by hermes--production-sg3-5ff9d6888d-7dddj (Yahoo Inc. Hermes SMTP Server) with ESMTPA ID d455c8120faa65386463a231ee56d5f9;
          Wed, 16 Dec 2026 21:15:03 +0000 (UTC)
From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
To: David Heidelberg <david@ixit.cz>
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Jiaxin Yu <jiaxin.yu@mediatek.com>,
	Shane Chien <shane.chien@mediatek.com>,
	Chen-Yu Tsai <wenst@chromium.org>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	bui duc phuc <phucduc.bui@gmail.com>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	linux-sound@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	phone-devel@vger.kernel.org,
	Stephan Gerhold <stephan@gerhold.net>
Subject: Re: [PATCH v3 15/16] ASoC: codecs: tfa9865: Add TFA9873 and TFA9874
Date: Thu, 17 Dec 2026 02:44:55 +0530
Message-ID: <20261216211456.1160778-1-venkat.yadlapati@yahoo.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <558b4d7b-5b46-4219-8606-d28af8d76ad3@ixit.cz>
References: <20261217-aries-audio-v3-0-d756b6ec56c3@yahoo.com> <20261217-aries-audio-v3-15-d756b6ec56c3@yahoo.com> <558b4d7b-5b46-4219-8606-d28af8d76ad3@ixit.cz>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_131509_136759_D32C90F9 
X-CRM114-Status: UNSURE (   9.11  )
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

Hi David,

On Wed, Dec 16, 2026 at 10:04:23PM +0100, David Heidelberg wrote:
> Please don't send another revision:
>
> 1. when you didn't addressed or replied to the comments (case of this patch)
> 2. when there wasn't enough time for a developers to review your code - please
> read [1].

I'm extremely sorry for spamming the lists with this series. When the
Sashiko findings on v2 came in, I couldn't stop myself from fixing them
and sent v3 right away, much too soon after v2. I'll wait for the
reviews of this version before sending another one.

I replied to your v2 comments here:
https://lore.kernel.org/all/20261216171035.337836-1-venkat.yadlapati@yahoo.com/

The file header names the family in v3, but the Kconfig prompt and
help text still list the chips. The next version will name the family
there too.

Thanks,
Venkat

