Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E6A5606A333
	for <linux-mediatek@archiver.kernel.org>; Tue, 22 Dec 2026 05:04:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=m4AqtsCY;
	dkim=pass (2048-bit key) header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=KkZ3EZw9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=9S9FdDRruUVysVlMQxhH34usYATMRH5D0H1+8EKrLSk=; b=m4AqtsCYeETm5j
	A6UwUVE82OEJoiGEltKqOhuNDiw5yAFb82jGwXW1uBC0OEkRqpaGgV7yqd4xxpjn/Q6/Uule1HHIh
	4jp1hNttAFTyveJFiuGbbqCW1KFGoIPEe+woQHl3pR0CXB2sFluMbyFkTB5SRHQRS13dmo8OivKfg
	M0ymem9vPqP+Wt17bE3QRbl2Dpv/cbxX9mB5UpjL6MiWZt/TTWti6JwIsueRRd4HA3LiykJ50A/ai
	f0GsgYcr54LUevl+XlFp6g7idZ6oPILTndcqRHvJgP12WUKJzBgaXsDR4uVkDFdV6fMiF5c9uFSgI
	M+Vg6cWv0X3mx5kk2hSQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfs34-00000009icq-0E9y;
	Tue, 22 Dec 2026 05:04:30 +0000
Received: from sonic303-2.consmr.mail.sg3.yahoo.com ([106.10.242.179])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfs30-00000009iUz-40Xr
	for linux-mediatek@lists.infradead.org;
	Tue, 22 Dec 2026 05:04:28 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1797915862; bh=9S9FdDRruUVysVlMQxhH34usYATMRH5D0H1+8EKrLSk=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References:From:Subject:Reply-To:Content-Type;
 b=KkZ3EZw93pc7Qdysf+kbdAwHNQAmM7vpYqQm6oxkgQ+bYYzxZPAwM66+3qjEDOtv7UuuGvt5pNl
 HHOfMObWOSWRM2JSuDqCNEczVR5oB8LjFLMNX8CA7w5Yi2Njy/NBn4YAHDBoa2Pr56DAyABdn8VeP
 Om4fdSSkUl7Iun0a/fun2XcpWloGRpy14wIhqnt26iU1ScuRe3REQ28jd06g9EkZ+ByrlpkGCFsKN
 699wm+uY3pGSiqSXKR5ZX60NG4PX5Src6FFV0NcdI5vsI2YOFqkvXfZeBAGjgsPmcHCHRTiHIcQ1/
 UCWolBBId/N7VIdENefKv7EYC1JkGbqYoFbw==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1797915862; bh=8Jlf1Dik9HX6pTijf4ckeHo1LRQduLW+W4GB/B//o4V=;
 h=X-Sonic-MF:From:To:Subject:Date:From:Subject; b=txZFb9DAd3KWbejPEDKIFoLxga7
 rY0m3SImJWunEgIz57ZCx/BezlGjT5llMplbNdbhX4dKX1QRO7RLScPdJwUQUUmTOzSvAt1wl1Deq
 9PafqwpPgwCEDSPiCVCownDJgPyc5INaF3ds3SPZfx8+lpHVCLGTk+cDY1C76AxbnD3DMQ6tCiL7u
 3WpRGsN4YrpKPt7azJ12szBYPgbtmi886U8xnwPvXJA9ol7+q6nXIH34l4NZ+elOhdCMKtrh9Jned
 4GRZH7tiT0ZvZKH/mbY/dIeyjc5lNsWxCJ53gQ5SAFi1lEJgA/truW/pFvjUjlbgkkXJq2xpR0av4
 Tu7ZjHQ==
X-YMail-OSG: VlTQMaEVM1mtPwAFrWu3uk.2BtZSD1xH4U7bCpXHDtqWf75uTv9cPj1pUE8aWZS
 kWvs8hfDhbaUjyIuSlSw4uGUjs8EGHJs.X0SLqnL8I2C4iIZ7r47Ag4g_xtf170cD4BUR0VRISUk
 i4obFWO48sUZEu5y7L2n2NwsUAlhL8AFQUdceQsbvaSawcTKENFHEgWUndTQzxVzOZvDUEq_Ot5j
 POX4q.uyvdGej7uNpEleBr5EAYH.iTp2jgvXANSGxmHl5ZoUELfbdcVhCLqNuqX4ijDKj6S8H6XU
 mRMl_p8rzZRulyHkQcI18CK6qu8JPDVoX4xRMPZpUwDG4PgLof0_2WXIBi_82xPBjHWH9TNS7.Y4
 o6cbQ_p0L5jXKMHZGJoxgjqi9KKVx_jSCTkGVULgbK0GDhtH5Bbgf9GPloiEwV8q27m7WHvvBDiB
 BD1UQK_V1r4bfLfgd7Yhq3Exu.C1XgIvao7az4tp.bnpHqQ6Oc9kggsT4zDxTfi8YXFNAvgTs52L
 CzuXxYBzpnR.iPf.3lesUPTtnpJ3q.vPeP5nbzDAG1iDawmCBfj6aAViCz10fUuhT8PSYJBqEIik
 MYyG8Z0xI3nKx9UBHj5jPrqsOA5fFEXSr42TcpfmguWJfGLjC1issMB9xzqSbS.nyRXCB5t5CN5k
 5XjkmVp92INLUHvZzCEpZJePrlwyqpE18pyTPUtsRqj3CEHfnzst7ycHU4SJeGG4ODzx0.ZylihR
 4EcUo43cPVNCcUMkcDPn5jy2qKK_._JwjGc4wl5kTtBbCRh3VHtHmbRXd8WNhfD2CPFse6SL6LLK
 qAmRLGPUuK8904TTcA1QuxVnpu2mcmzcos2mwU4Zi5hKqtKuy2biXwbdPSmrrzzZOxRRzbs1MWoY
 olgBwNngXExtXCvXfYqpj7KhkEjMZYNiceYhITLXMwFgXnvgxc2m._FugsRlNBTe94JX3odN0MR5
 _WYWsdWbZyoy.BT8qMFXjt0f0GYSr8aQxh_C9jfxEP8rCPGeSvxCvxyWmVWMybEye3aTjhG0v7hH
 idO.a_sBceKGP.CI5F3THdbyMPT4SzgQ9tuyjGJiUb3TecLyXqKWelIDWoa5mIdzKbqMxPQoeRnK
 bZbCQFvzD_ShcZXBZUmt0hC4XtbJS3lPcQ21Bk3rubGGgUZbhr6pgQxLcFDPHBf3PoNaJ66gWE25
 EqTczhnHlWcprWFQ7hejvQLjla43mA6RbxEhpnjlsbEPAa4lQ88itIxV1EfJJD4Swalj6uAta7Sd
 YdYsVPqpPscEKiQnSUHD85j412TPjC4zj.zsGbZLNcfDTo_k62XEOMMOXKyQrPxC0Mwhg8NxHKl0
 I_jo1XwAoATQX1nt8BqOpZOsS4KS9OTyjiwR_eOUhwYPO67iRJI50CkJOXKjoi3wU_t4LHCFG6we
 J8NR5mZjY.OR0DgOUVfI2as4eJTxg_7zvxM65a8LM8rT6UfNnHbr0glYc1dOTDpUVyMy1x4hdC_R
 JiYOfJLEE.WPSzxOKYzpHgWOeekAeXOagixbsx8Gewyd4ZchiQMv4loX.8h5BhD77wjpYYFXH6Ik
 PmrZxT3DmX3u.5smwLnOlESe3qMip43HzslL1fcSjqHtG7PWT_GfqR1v5bEouULP0eyTfdf3H7J6
 dnlkFkFwuwEl6SV5iIywRfUkzyV5jL6dpNEk95beEL3_9KCW0IL.8vUCq4kKWW3ccnHEzoyauuGT
 2PTOdJbr21Z.JyzIkHwp4ZUCNw_yFqQO.fV3Jkp8HNrqzJMBlKH.U9piPDtdRigS6j3mFJ.hkvlI
 mmI..rrxWETctnc4Vn4bmeW.znDUKpGy_GCG8YN1RHEMt829K.1ePD2mfB8pK9be9wVHbUSfdXWZ
 T7ht94XfO3GCOpklvU2A5nM1beao19zEYlEGRg_HvNd1UGSlog5TrLngAW7AzFWaMsMxGaPlq7fk
 U1ydQ5osiFsJ.RAvCedZrF0q4xzAiCgjp29RfRAuv.ptNQm7umQ5NO38kli_BW45IeJw0d7Zf4jw
 jkMfrJIlMetyspTcXKVbyl2Z20pUusE2tXpx0YHdxMDrZpF9XLlOK9VIAtKpEJmTrTPpFn99mxSg
 GuLw89_ypcywmpKPyBqxrn7xmtn43R82HZcGXx21qIbBC3hAmoHzflwx4c35CwripwFobaWBohg_
 DlM0XcQ2_LYcjVWczzdQ_doGCTBVg0NxSs6WKBXRSQ.V9bF9BvW4nJLBs0PBwvge7EbYBoluKFKb
 iQFtZv3g9V7NSaUF8J5JHdLpUwimmAdwFVRZRasPl26dA.znbFpMt9p4j6GnclyEnjUwJr9eLClz
 KCy2z9pP0g2rc1zj8Ky1V3Q--
X-Sonic-MF: <venkat.yadlapati@yahoo.com>
X-Sonic-ID: 1026c5c5-44ea-4b25-b0d4-880a2e601b62
Received: from sonic.gate.mail.ne1.yahoo.com by sonic303.consmr.mail.sg3.yahoo.com with HTTP; Tue, 22 Dec 2026 05:04:22 +0000
Received: by hermes--production-sg3-5ff9d6888d-l47bf (Yahoo Inc. Hermes SMTP Server) with ESMTPA ID 78e948768b4ee8ba6acdb04dabe20266;
          Tue, 22 Dec 2026 05:02:21 +0000 (UTC)
From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
To: Nicolas Frattaroli <nicolas.frattaroli@collabora.com>
Cc: Chia-I Wu <olvaffe@gmail.com>,
	Ulf Hansson <ulfh@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	phone-devel@vger.kernel.org
Subject: Re: [PATCH] pmdomain: mediatek: mtk-mfg: Fix the size of the nvmem device
Date: Tue, 22 Dec 2026 10:32:14 +0530
Message-ID: <20261222050216.24322-1-venkat.yadlapati@yahoo.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <xXEs2_9tQVCNntLLbwd9Og@collabora.com>
References: <20261213-aries-mfg-nvmem-v1-1-9d0f6072312f@yahoo.com> <xXEs2_9tQVCNntLLbwd9Og@collabora.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_210427_202824_FD998311 
X-CRM114-Status: UNSURE (   8.96  )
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

Hi Nicolas,

On Mon, 14 Dec 2026 13:25:54 +0100, Nicolas Frattaroli wrote:
> Plus, I don't see how you can get -ERANGE from a read from the
> nvmem cell.

It's new in v7.4, from the commit Chia-I found: ae35ac13e1a5 ("nvmem:
core: reject reads and writes beyond the device size"). The driver
registers a 4 byte device with the cell at offset 0xd8, so every read of
it is now rejected. It isn't related to the DT. Sorry, I should have
named that commit in the patch.

It's also queued for 7.3-stable, which has the same code here.

For v2 I'd keep the size at 4, put the cell at offset 0 and read
GF_REG_SHADER_PRESENT in the callback, so that the rest of the shared
memory isn't exposed. Is that OK for you, or do you prefer this version?

Best regards,
Venkat

