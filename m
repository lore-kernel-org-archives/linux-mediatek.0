Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A15B606A31A
	for <linux-mediatek@archiver.kernel.org>; Tue, 22 Dec 2026 06:04:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=g+jwf4dc;
	dkim=pass (2048-bit key) header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=W52oa5zk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=LUyIXd5N3C9JcIADJwsHxSP++3yFJ2knpf69/cI2IzA=; b=g+jwf4dcJ4QDI8
	IpKLkJxu+Ddvbe8nDiDrWqrqwdxHC1theS1g+vyDpbA60sJU710EpW6Qn7nqD9eYYKYBuT9LIR0B6
	cuZecLBXctIVZXpGploDM4Em73kgpDiRSHA0y1zPD555lt5kr+8/ScZEMj641zH7Tp6D/K8wq22rB
	sFd1kKCkbFD/YCl0F+d7m+6hOiDVbvDIyF2nZi8LjlMqFmmy0gP5MIwM/lnkuWr/DQlTODcJQBEiW
	ceyPZFOAKwgVvUBzsODAGOVDLfyKja89huViDsbzw9HC6ORByHgNuOWyUmJ3DlvmKFgPEXtMAcw2D
	b0SlIcK2/h6GlCMAX1rg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfszX-00000009njN-03ne;
	Tue, 22 Dec 2026 06:04:55 +0000
Received: from sonic306-46.consmr.mail.sg3.yahoo.com ([106.10.241.166])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfszU-00000009nil-2rxE
	for linux-mediatek@lists.infradead.org;
	Tue, 22 Dec 2026 06:04:53 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1797919489; bh=LUyIXd5N3C9JcIADJwsHxSP++3yFJ2knpf69/cI2IzA=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References:From:Subject:Reply-To:Content-Type;
 b=W52oa5zkTy0Wa3b1lkB4VgzCUnil65atUX+at5s3dbrxPUCeqF3cHLHxDUmpIe5KlAPBwvpyxCP
 OuCfcpcFhgGgOGPCUh18ePBfBakfQV/Mam2pCCFWzfYd2SV7FKHIzclGnPSx08JoOzCJXVAtEQw8l
 E1yFXGwkntHZPRhHtqlNFI5B4f8tOXMqVUYc6C3hpvF6uPob5Kk0Tq5n5YC/aRZ/p22axSvKSSnnX
 FpiYILrqEtc/GBtpjvEGqJVAn9cGS53GNUvCDJRmOrwYQthJ48iPBtOorFRoxwDgEMbaXVRISE/Hg
 GvAJzzIVA5E+rKFHlJ/U5YBEgK3vrbLWMlyA==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1797919489; bh=/VZ8iJf7cwBXPkyBbTomqdydzvT4US5ZgnxRFpsoYzR=;
 h=X-Sonic-MF:From:To:Subject:Date:From:Subject; b=tUdLmOPqnPt/n5DQuJkgUvAHlxR
 cajywiHFZUz+90Vfox1iHHonVzjkulkTdiI3eI1jbJ8RxWbqVwyffbt9Yn0hKiQ3hq+3jSY9TGweX
 f4286zw4ZClVv2y5Wshn43fPgSomg/dIpr3pqIeSs4SFoyqpV2x5XlQlksBP42tH/NgXlZ3PnJJgP
 STbqxmE6iMKaiPpcMnwIHVDYCbL2iECBRlm38Gr+mFbBM7ORumgaqvlqlTxs46d8ojFO1RzL0Z/Zw
 I1JhvAXUmveplmz65EPn8ZDTNy2vWrF8Ff4vjtP3PckmUDfN18dcqR2N2L6AprrVbD50wo2oNhIth
 ipRZSWQ==
X-YMail-OSG: EgKH2rEVM1lKzpjrNC6rYyNXXq0s8JBzKTM6hRfNo8wx6lEEWZYogXyJ5BFz5E_
 0Tm88OnZ0XoRnOzu.ZAfHnja1AwfLflYHMKgw7fkFECM7tBrSnw30Q4lCNGOt1JmJGGfoQ1wBp01
 LCS7iY9BDyfm2H4ZHILvdjzlAfneiJqPOFiFglZU3OJ3OE5fQ4Q636YGnaWDyb0vZ5PCHkBqNk1H
 OMTDN3AVfkbUGX2l67AOxyPfXBj4iBQ4mUiUUeImHkFCube5hz97NKXQSf.FBMIb7VjSmWN0f7W8
 J6Ef51T97xXWUCR8EJ8YpFld2X7AmLoAzINCmwA.Hn89830RTFvH8dL8as_8tr5.NvMCDEmXN67I
 vmfWRW3VRWQZC3hTG4QoC2Hk7hc0wndrBZzMl_6S0Rm__NZrQzxyCPo3gEp99EjNurpzAuzkg9cb
 6_lDAyOS.azOmUo8XqL6UERN2XEvvaTBz47CnE1fq31BmhjbAQQiCk_Pp3BxL9OzPfTHf0IullNb
 HoC1nriWTh9TbZZLpG8dWPaV6x8cKQtSNoaof5ERkMaNUmNf6WvY2rMo_kd9OyCXqQyTiA9JX9Fk
 ZXkd8G0_yCRQ8njZCGfaJTJWbf1Pko2zzh7.7MAtn72tnrYdEHUzk4LcGYiF1_wrqQjqcbfEiCee
 I3MSi2MlhdNM5KwzNceovkM.F_yjPb.BaCkwl114ndpxxL9b5PFGnrNpEg13InY9PCkuOAlTM3eM
 IEiTsMBy8QB7Zf0n_E8lJ5XsH.YOsUHzCxYxL0kYpiDI0rT2EtV6Vx_GkXLscUeMmzyiHiUDBnNa
 a10u_KUH6swLxu9RYf6VktAgmp48WOf1etNWjIwTWI96Iife2P9S3o6heXd7ZX9pWNBXFUXlKUFB
 WenVsJdc7X_dGCF65bH6kU3ZfH3Mvqvc2QA_WkAV7iMH9QzqLzJTDEm9FFK_55xf1uqvCPSIhqNa
 l0E6bMK9U9fQFuTPIU.cpD3aVDez_183Vupl1IuHaESFw0ISeyeoEOboxfFaQwhC1umIkYgyLu_f
 C81Wxo5O6Dsl7oMfCAzv_qlzMCx08rUIXnTZnDht65w8zT0yh3ucJ8PQwL8miLUtfMv2nX3M9lPu
 hXZQhs4ZkNvYISyvPG2u738hMqIOYqLLk01YUMMFRAMpsIxW9jrFJ9hq946z.EbVEduj13XYGhk6
 vV02K7VQSaEP31IAXGNeje8jFrjObQ8XJsFd4KyhoJOYiUZ8oB9ngZti_QzskX_6MDdrusdaARhA
 8GUnWT.o7w0ZI3fUGlzcrl6nIuUZsAUBbm336CWKko98gju9Ljb_hUfpx6dRo69d8vu.2H9JajAx
 Xs.ae3mPKsAvhtVJk87NG0mz_TnKM2zrJDMzjvkw_fgN2b4Z0sa0WrP0Prhtu.MJpRLRDcewfX1i
 u1FlqBpBSLgeVlCEfGZPzK.PMOYomr.LToZbT9tsOWsxAK9qrCFp1aEEKyAwIb3Eon0fkbzrMMiQ
 BenG8rMxV1_7E5QUGEvotrOSfKI.czGWqoLf0t5OVdK.oiyeNiyfCPHDYJ88UlxLnoroH.2YmxRB
 qGKq9tgGSbomod4mnZnpIh0wbzXk2eNfOURszJEnGbWPTWqVGbaHTtAjpeOTFV8eMIdyVdNZyDy3
 _XsYMc8pgWWCkNvwbnDnDc.qq0jskgGpAvps7JPZ2N2PKqfafDCf8_hE1UGhKE_Y1LfYPOvSNCHL
 HOGai1cZwJG5hOaWrOpZI18EPKPGhDyb2V_JMhhghI9d818bBbeJt736p.LRrk2ytD09qKTRYvUd
 QPvo4FWCOPlJEUsoiE6lhFC.S36Vwg4F6h_s9pdhikPXhgy0MZ0gs2HeIvpreww22Dx0siwZpqiK
 1H1qalgbqD_wwwPg677Gt2fwHYzBY_TWujdRo_yN3BGOQadbXF4ejGosnmyiYO3aFIdRS36PucGf
 b2l656Yi2xcTRQZup7zrXxWygWsE5TSi6tz96weZfBg1WxzXNCaqGLwxWHCte8fxiTDNCI8hL.Uw
 8qEn4urXjGZOJJEspBghyr2iP9hQYWwBzToHXVz1NxTCuFt7xyW1gp2jAhI_NvTsoIp1mjNIV1yS
 _gI6yVMIYx8tmjl0N6mUdEZk.UQY4Y1ongeYPFxheSavawmwLtmHF4b1kyCaBTQZR1qfsxzBUAyP
 f1J2ga42REj7vlwPrBJob5Ti.I9Oey2nIpmsnzIbP_J_YpNVXJ0ikekPERd8ByBCiPohN__Pe9fS
 5QOO_3yqaWCvxyJJhR0Xo2DLVWvQimTLh5XS06dan8Cw5ZV4CUIQaGIVykvK9gJv1D9WivPrV21W
 8W3yM2OGMqXcY96LDaDQcYJQCXIeQ7cHc0CR_ZUXF
X-Sonic-MF: <venkat.yadlapati@yahoo.com>
X-Sonic-ID: e1d0fcd5-045a-4e77-bdfd-c6b6751ff35e
Received: from sonic.gate.mail.ne1.yahoo.com by sonic306.consmr.mail.sg3.yahoo.com with HTTP; Tue, 22 Dec 2026 06:04:49 +0000
Received: by hermes--production-sg3-5ff9d6888d-6r2wm (Yahoo Inc. Hermes SMTP Server) with ESMTPA ID fae496711518836824d7d5794d5230bd;
          Tue, 22 Dec 2026 06:02:48 +0000 (UTC)
From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Yong Wu <yong.wu@mediatek.com>,
	Rob Herring <robh@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	"Joerg Roedel (AMD)" <joro@8bytes.org>,
	Will Deacon <will@kernel.org>,
	Robin Murphy <robin.murphy@arm.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	linux-mediatek@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	iommu@lists.linux.dev,
	phone-devel@vger.kernel.org
Subject: Re: [PATCH 0/4] iommu/mediatek: Add MT6983
Date: Tue, 22 Dec 2026 11:32:36 +0530
Message-ID: <20261222060238.34499-1-venkat.yadlapati@yahoo.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <c742ec86-f7d9-4e5d-8131-e30034332af9@kernel.org>
References: <20261213-aries-iommu-v1-0-707362ad3b10@yahoo.com> <c742ec86-f7d9-4e5d-8131-e30034332af9@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_220452_922908_2434B1FA 
X-CRM114-Status: UNSURE (   4.84  )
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

On Mon, Dec 14, 2026 at 09:09:44AM +0100, Krzysztof Kozlowski wrote:
> Any reason why two subsystems are clamped together into one patchset?

No, only that the IOMMUs use the SMI at runtime. I'll split them in v2.

Best regards,
Venkat

