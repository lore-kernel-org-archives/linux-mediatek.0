Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 150EB606A31F
	for <linux-mediatek@archiver.kernel.org>; Thu, 31 Dec 2026 13:07:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=w9h4QXlR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=p4L9XFwmYh3lG1Z0seWzGj3RBr4UGVapHxwXDvlTMr0=; b=w9h4QXlRlnUUV3
	I7HXZ+EzzrnNRvsGyGT6YgImNILpGj3lbOG0LubJxIUIeRUoV2CNT3hGj580YqVSZrTy+0++8D+gZ
	dQ1q1IM9jkm5OD40rhawMfM/nYQGgSyhZK7BAb0oCVndE6P8Ebf8906ahu5FSNN1D49AJqNXaE0Rj
	fNPXkkGHrVfzIAsWgp6+OQ+1/k8zXilz7q1UI8z809jsM5XAO73D02G4iTaK22+axsq2l00WqqYUH
	v267+4G9ZJyV9DGxxWteJVqDfSc9MZ9Uh99HMvW7P9zcJp8edjkZh0o55m8d/qiak8JXqcjyipTs1
	STah3VZ1P/LDDO9onnUg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjFsi-000000007QR-3LJD;
	Thu, 31 Dec 2026 13:07:48 +0000
Received: from mail.erikinkinen.fi ([172.234.120.78])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjFsO-000000007Ik-1otW;
	Thu, 31 Dec 2026 13:07:29 +0000
Received: from toolbx (91-152-59-168.elisa-laajakaista.fi [91.152.59.168])
	by mail.erikinkinen.fi (Postfix) with ESMTPSA id 8D9F220221;
	Thu, 31 Dec 2026 13:07:24 +0000 (UTC)
From: Erik Inkinen <erik.inkinen@erikinkinen.fi>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Lee Jones <lee@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	ChiYuan Huang <cy_huang@richtek.com>,
	Andy Shevchenko <andy.shevchenko@gmail.com>,
	ChiaEn Wu <chiaen_wu@richtek.com>,
	mfd@lists.linux.dev,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Subject: Re: [PATCH 2/2] mfd: mt6370: Register the indicator only when described
Date: Thu, 31 Dec 2026 15:06:47 +0200
Message-ID: <20261231130658.16355-3-erik.inkinen@erikinkinen.fi>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261231-fanatic-chowchow-of-perfection-de5ded@quoll>
References: <cover.1798619643.git.erik.inkinen@erikinkinen.fi> <ac4f5ac471bff33a6f91b9b4ac86dd1ff454a8a9.1798619643.git.erik.inkinen@erikinkinen.fi> <20261231-fanatic-chowchow-of-perfection-de5ded@quoll>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261231_050728_619677_22AA891B 
X-CRM114-Status: UNSURE (   8.84  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-7.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Dear Krzysztof,

> If your LED driver fails for some reason, that needs fixing, not
> MFD.

I agree. I will drop the MFD change. With the indicator node enabled
and no LED children, mt6370_leds_probe() returns -EINVAL before it
accesses the hardware. I reproduced this in UML both with and without
the proposed MFD change.

I propose fixing this in the RGB driver. When the controller is
described but has no available LED children, the driver would turn
off the unused outputs and return success without registering any
LED class devices.

One detail I will check before posting a patch is how to handle the
fourth channel. It can operate automatically as a charge indicator,
and the driver currently takes software control only when that
channel is explicitly described.

Best regards,
Erik Inkinen

