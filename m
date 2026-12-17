Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9386606A32D
	for <linux-mediatek@archiver.kernel.org>; Thu, 17 Dec 2026 21:08:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hXFOVdMR;
	dkim=pass (2048-bit key) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=ad2aLZ6m
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Subject:Cc:From:
	To:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=UXEqwHdwOKFGNUIkG8YUUpJDZFTgPHM65EVHOtDW8DU=; b=hXFOVdMRL+5OCF
	7bV8IgP3gqhnMI2ldd+mYxm9Qj/Y1tSH+bRuY5bIfmgDzneGKNB1oz8KMYuQnod7nvEctgzPDghMX
	xHiUVswFnDaKBzmVfy+XbQwyQuwSdd0tB/etHuVJNxGN0CBtHt9ZQJ5md3LGvXF3aao5LcZAsk+hw
	VHqQhE4yaAH4+COHlwQWGT8VrHwTwwKrfrV5BaJKGzdI0iBtfUS5BtksW5vxOgpMBWCLhGqdHmgVO
	c6WAgJ/f1MMPeTG26bfzR3d5GwnxHIoHiLd2qdLdnVIcOC64a8zXGqsM2E4LDxs7acLv9qPcp8vd/
	qoZomZoeRorDMRzGBLNw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeIiJ-00000000Q63-1e1Z;
	Thu, 17 Dec 2026 21:08:35 +0000
Received: from mail-10629.protonmail.ch ([79.135.106.29])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeIiG-00000000Q59-1WMY
	for linux-mediatek@lists.infradead.org;
	Thu, 17 Dec 2026 21:08:34 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1797541707; x=1797800907;
	bh=UXEqwHdwOKFGNUIkG8YUUpJDZFTgPHM65EVHOtDW8DU=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=ad2aLZ6m6iaZ/r+9XaiQn8nZSq6Ji5cHdmT00KLEDDEz7uCFGuyLKFqMVGje2yxFz
	 pbKbzvopHsYX/rzjKchGpH0g5tIEQnRBvRQp7Lrp95VbIj7C3j2ycnYnRsYwmbb4CT
	 YhyOzGjQNlfj18mPVpULux7Cm4CFMI5voUnUIfZARO5oKEAl1JNsI47i2Gq37cka/s
	 akL3bQz25dlvseobLXCXcgoTm0pAgspC+eWF0J+J+FfkXAgqQNhSn+ia02ldxx6MET
	 FCfTve5LJHjSt0WxMWaCwEDTv8jTi0pWIRPtbT6Y/4Xh7nruZ96itJqHg7GGd+m5Y3
	 iXNMyhBuLqYaA==
Date: Thu, 17 Dec 2026 21:08:21 +0000
To: Lee Jones <lee@kernel.org>
From: Roman Vivchar <rva333@protonmail.com>
Cc: Eddie Huang <eddie.huang@mediatek.com>, Sean Wang <sean.wang@mediatek.com>, Alexandre Belloni <alexandre.belloni@bootlin.com>, Matthias Brugger <matthias.bgg@gmail.com>, AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Ryan Brue <ryanbrue.dev@gmail.com>, "Tianping.Fang" <tianping.fang@mediatek.com>, Sebastian Reichel <sre@kernel.org>, Ran Bi <ran.bi@mediatek.com>, Yingjoe Chen <yingjoe.chen@mediatek.com>, Nicolas Boichat <drinkcat@chromium.org>, linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, linux-rtc@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [RESEND v2 02/10] rtc: mt6397: handle non-DT platform device matching in probe
Message-ID: <qzanBnYO-_c8T26KGeBpw8F4o0hrtDnfbtbcP8oIMIMzJ8Gwp5Gl_4uCrCalUV8ERczP2ergCUVEqOyJx2q6X6B2eXSvCOgz9lazsJxuKh4=@protonmail.com>
In-Reply-To: <20261217202727.3810229-3-lee@kernel.org>
References: <20261217202727.3810229-1-lee@kernel.org> <20261217202727.3810229-3-lee@kernel.org>
Feedback-ID: 173184497:user:proton
X-Pm-Message-ID: 58c02ed83c9b8ce54490661444cbb751acea7cd8
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_130832_557203_37499537 
X-CRM114-Status: UNSURE (   8.53  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.5 (--)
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
X-Spam-Status: No, score=-8.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

On Thursday, December 17th, 2026 at 10:28 PM, Lee Jones <lee@kernel.org> wr=
ote:

> The parent MediaTek PMIC MFD driver instantiates RTC platform
> subdevices even when the optional RTC child Device Tree node is omitted,
> and devices can also be bound via sysfs driver_override.  In those
> cases, of_device_get_match_data() returns NULL, yet mtk_rtc_probe()
> succeeds with rtc->data left NULL and mtk_rtc_write_trigger()
> subsequently crashes when dereferencing rtc->data->wrtgr.
>=20
> Provide a platform_device_id table covering the MediaTek PMIC RTC cells
> and fall back to platform_get_device_id() when no OF match data is
> present, returning -ENODEV if neither match path provides driver data.
>=20
> Fixes: 29ee40091e27 ("rtc: mt6397: Add support for the MediaTek MT6358 RT=
C")
> Closes: https://sashiko.dev/#/bug/linux-35993d35-d776-4f86-9bd2-42c6ee078=
f88
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>
> ---

I'm not really sure if this bug can be observed during normal usage,
since all mt6323, 6357, 6358, 6359 and 6397 have RTC nodes in their DTs,
but I have reproduced the issue by removing DT node and triggering RTC
alarm. The driver doesn't dereference NULL pointer anymore and alarm
works as expected.

Tested-by: Roman Vivchar <rva333@protonmail.com> # mt6358

Best regards,
Roman

