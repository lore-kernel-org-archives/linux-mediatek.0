Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19E48606A693
	for <linux-mediatek@archiver.kernel.org>; Thu, 31 Dec 2026 13:07:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=aFkxivRa
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=vqQKe7anz89H1k7yA7HMlG5i6HosL4sp6/i0Z/kZVXU=; b=aFkxivRa7jUjEx
	VFCrnc43L37jXVMD4ftjIYNEq4tAJhtnhy2oIoZ/+XRh7019FcXa+VLmmLG7gZqrm/ukIqhElgJZn
	icDFvTE+3sIAKGRAe/VvmjGYGXJQBZxWzglTJsbUTYXKs0q7GXlnU22mw1q+h9YdnWCq+HvhxiOI0
	qqUYuMV6hjoRvABTrzUPELfv0d/NiSfnb9sHUkFzPicqb8APyEDG+qXGv7btrg8sSjzqVP0DnP6MM
	iTgmJno0VLJTt92AJiyGV5A758ibtX0QNy/w7SY30pCIeMg7/FmgMZvOXLlYEeFlTFTVga4m3NyX4
	I3pNCBRTFH7oLXXVLjzQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjFsP-000000007Jk-1uI4;
	Thu, 31 Dec 2026 13:07:29 +0000
Received: from mail.erikinkinen.fi ([172.234.120.78])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjFsN-000000007Ig-0GIP;
	Thu, 31 Dec 2026 13:07:28 +0000
Received: from toolbx (91-152-59-168.elisa-laajakaista.fi [91.152.59.168])
	by mail.erikinkinen.fi (Postfix) with ESMTPSA id C745720076;
	Thu, 31 Dec 2026 13:07:20 +0000 (UTC)
From: Erik Inkinen <erik.inkinen@erikinkinen.fi>
To: Roman Vivchar <rva333@protonmail.com>
Cc: Lee Jones <lee@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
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
Subject: Re: [PATCH 0/2] mfd: mt6370: Allow boards without indicator LEDs
Date: Thu, 31 Dec 2026 15:06:45 +0200
Message-ID: <20261231130658.16355-1-erik.inkinen@erikinkinen.fi>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <4EQNE6RgNIP748DOVLnCMX2k67ws6Ce52yqOsUV2hz3gNpehttSaKCz3seEdfN1HflKJWZj8ekbTvdrewZrbQ5arWOcufSM7DCOcaNfZr4E=@protonmail.com>
References: <cover.1798619643.git.erik.inkinen@erikinkinen.fi> <l_QN1-_Peus6Q8ZQVCQeEjqrAfyrKgFEbjDtI29JMvL2OZYnybtf7Y2WX3nySqtw0LVFdCVtAULRI2Z0OCX4eYIthWQ444nz2CCsqzp305o=@protonmail.com> <20261230151352.19935-1-erik.inkinen@erikinkinen.fi> <4EQNE6RgNIP748DOVLnCMX2k67ws6Ce52yqOsUV2hz3gNpehttSaKCz3seEdfN1HflKJWZj8ekbTvdrewZrbQ5arWOcufSM7DCOcaNfZr4E=@protonmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261231_050727_267941_F1A609BB 
X-CRM114-Status: UNSURE (   8.23  )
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

Dear Roman,

Thank you for clarifying. I used scripts/get_maintainer.pl and put
ChiYuan Huang and the Devicetree maintainers in Cc. I understand your
point about addressing the binding patch to them directly. The
phones were indeed running our staging kernels.

> If I understand correctly,
> the indicator driver failure shouldn't prevent other parts of PMIC
> working?

Correct. In the UML test, the MT6370 parent and the flash driver both
remained bound when the indicator probe failed with -EINVAL.

Krzysztof pointed out that the controller is present even when no
LEDs are connected. I propose keeping the indicator node enabled with
no LED children and handling that case in the RGB driver. That way,
we no longer depend on the kernel retaining disabled nodes.

Best regards,
Erik Inkinen

