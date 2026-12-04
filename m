Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FB40606A322
	for <linux-mediatek@archiver.kernel.org>; Fri,  4 Dec 2026 21:35:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=LlaOEA6d;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=mr/5JDE2;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=YbUDR/Qi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=B/aoN0GoWFW2QGY1nizOFz+0VzaigtTVyKe7/YNUTxU=; b=LlaOEA6dOkxVam
	4vveRWbzAX7D1SVYC6hUPTY4GzGz5JMxpwJhfPY+wON79ZKO9Z0ps/6n/Fm6UUb/Wu1uzT2PDhWRt
	HEQAhYIJL8qHpLGkIvO/k7WbV6mn937x43Y2QlcqPNlpxd9G/tMZeOwRuBgK7Wj4tReAjSLDurb9q
	lqfLdktzU0CsPhQPFs3lUN6NJQe08Dr1PxLveQdP0kpLDSSUogELZqGyzMfqXYLeqXGrO20SRfqit
	vobrRroUN79TXxozu3f6dpx0aMcHjzaepPP3yqojHZcbFac/V9KOx1oz/5TOvjx0ktQHsOuVoq4hz
	pR6GxsUVkFEnz6c34GKg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZawJ-00000001YVD-0rAY;
	Fri, 04 Dec 2026 21:35:35 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZavB-00000001Xj8-3K70;
	Fri, 04 Dec 2026 21:34:28 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:Content-Type
	:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:Cc:To:From:
	Sender:Reply-To:Content-ID:Content-Description;
	bh=B/aoN0GoWFW2QGY1nizOFz+0VzaigtTVyKe7/YNUTxU=; b=mr/5JDE2tGj1E8v140Sm2ksnng
	SHennLYlS3bUoKD9KndM2fSg6D/+AJN3e9BAuyZckGaBXfgFfiQF0qeYDQlOzkqfepLA28ytsbD5R
	YiED8u02mL548bV43DN/R5j8m0T+elCLIgOwHrctDg0+yVmG/sFXLqJ3UShL1+AQRNskJSXnVTyGj
	ipTYC90VClDbq1H/pLzZ9eWE42zTbK6oqfMMg0JIOfDxVYQitQRXFC8D2GajdV9weD6UvoZDNa+bk
	BUGHcgw+W3nwKYLXZVkf73AfCK4mOyA+B/tr6ix9N9o919lwebzieamnic14hRXfe9IsOe0figmPX
	R/E+xGuQ==;
Received: from smtpout-02.galae.net ([185.246.84.56])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZav8-0000000EoBq-23XU;
	Fri, 04 Dec 2026 21:34:24 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id D55731A1943;
	Fri,  4 Dec 2026 21:34:20 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id A88DD603C4;
	Fri,  4 Dec 2026 21:34:20 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id A1F8A11EA1870;
	Fri, 04 Dec 2026 22:34:15 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796420059; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=B/aoN0GoWFW2QGY1nizOFz+0VzaigtTVyKe7/YNUTxU=;
	b=YbUDR/Qia2ntxqp82LfWbCjFQS/yvYEO1Ccd1hTH3m6clCr6qMdITzbgpHI3VIQqC2sqJA
	eLMnsKQh1+htx65pGVjRy3XLs/hwt2CdXznovIkfZSqYekYbEhrIyioqhGbJW++WvJwgEC
	47ebZfz8dF0j6P5hVr2m6Rw5I8CdPTd3NNLBsCeUqbX/hZkpwmITH3e/NktGk1u8hsAR6U
	dUCdPpy9ZPAobGnAgrDcjK5G7HXIN5uErLPlBxP7uJycyhFowCj9xTKqif56F67mM0YgRE
	X54nilDy15P5Q9dRPgPmkhqAIc9HedYlRkRviS5L0/g7Awtiev3dQuzJi7wBkg==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Pengpeng Hou <pengpeng@iscas.ac.cn>
Cc: Richard Weinberger <richard@nod.at>, 
 Vignesh Raghavendra <vigneshr@ti.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Boris Brezillon <bbrezillon@kernel.org>, linux-mtd@lists.infradead.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-mediatek@lists.infradead.org, 
 Jorge Ramirez-Ortiz <jorge.ramirez@oss.qualcomm.com>
In-Reply-To: <20261203040615.73775-1-pengpeng@iscas.ac.cn>
References: <20261203040615.73775-1-pengpeng@iscas.ac.cn>
Subject: Re: [PATCH] mtd: nand: mtk-ecc: drop inline from
 mtk_ecc_wait_idle()
Message-Id: <179642005504.1379194.4660928345640950649.b4-ty@bootlin.com>
Date: Fri, 04 Dec 2026 22:34:15 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailer: b4 0.14.3
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_213422_735533_8837ACAB 
X-CRM114-Status: UNSURE (   8.30  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -0.2 (/)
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
X-Spam-Status: No, score=-14.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 03 Dec 2026 12:06:15 +0800, Pengpeng Hou wrote:
> mtk_ecc_wait_idle() is local to this translation unit. Drop the
> inline hint and let the compiler decide whether to inline the poll.
> 
> 

Applied to nand/next, thanks!

[1/1] mtd: nand: mtk-ecc: drop inline from mtk_ecc_wait_idle()
      commit: 2b67775ab62b3f38a9400d1483e046c99364eb0c

Patche(s) should be available on mtd/linux.git and will be
part of the next PR (provided that no robot complains by then).

Kind regards,
Miquèl


