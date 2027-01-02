Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 963AA606A31F
	for <linux-mediatek@archiver.kernel.org>; Sat,  2 Jan 2027 09:56:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Qs/gkaR0;
	dkim=pass (1024-bit key, unprotected) header.d=miliangchuan.cn header.i=@miliangchuan.cn header.a=rsa-sha256 header.s=dkim header.b=UZnNkRwt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:References:Message-ID:Cc:To:
	From:Content-Transfer-Encoding:Content-Type:In-Reply-To:Subject:MIME-Version:
	Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=64NbfU1C/FXtWs57leLOKzNV0p4a8bqTqnzGR/+PEP4=; b=Qs/gkaR0IO0jLk
	h4mR4jJXNEEzkX24my+kflCUA0ajRf4yiIP4ORpTOHtYfuWJKDo68ZfEouJJ0mPe+ZdSrD4T9wnBo
	nGW9JqxQUMCo4AT223zFEdIm5A3AAfXUR9Zr+AenQhcDYTg1OpvgMMq6+jQZKPrNko8ALLZQNbC5K
	N6UBe2usUfZultF2po6dN4GyshGeLzH9PcK3V9GS/e64fsrKuIZhN9Gz8FaiYt8I4nuPOW5lPlr5p
	/DIkreGmBpr54t/Uiku/+CzKe4uFSWBW1MYL6M7PrVpHpn5EI+QWGFlB8Uvt/HDVjSVUImLVfsqMC
	DM91XbL/WG0N/8fkwnZQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjvr2-00000002JSl-1QIb;
	Sat, 02 Jan 2027 09:56:52 +0000
Received: from mail-200165.simplelogin.co ([176.119.200.165])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjvqz-00000002JRl-2pz2
	for linux-mediatek@lists.infradead.org;
	Sat, 02 Jan 2027 09:56:51 +0000
ARC-Seal: i=1; a=rsa-sha256; d=simplelogin.co; s=arc-20230626; t=1798883805;
	cv=none; b=GJyIkiciurAVkQkDp46EnXMcwUeSxScbZDA1ZcQ9WfnkJRJcJURzi3+msixXaTTy85wCatqgDQcFqMu3HclGWwX+CL0CQaZgPLlw3a7v+QF50/yQUMU+mfaUdN029NlA1C2zb1P8LU4F9sIZPihpOwGBDAcMBC3BzrtSXQsa1tT0vOG/d5m9v1Q4/TiDzCSSZO58nujyr3FQ+ZaMtwUCowM4YNa3DjyA/zkDZNUhyRRIBEBadIKb6UpkVOwFCTFZBP4tNb83XAy86IaBdiZBmDH2swMfrC7J8j+4zuCwvrxgcQqod7yHU7FUieKptaoaQS1qZLMFYahiD26Tz0ghkA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=simplelogin.co; s=arc-20230626;
	t=1798883805; c=relaxed/simple;
	bh=64NbfU1C/FXtWs57leLOKzNV0p4a8bqTqnzGR/+PEP4=;
	h=Date:Subject:In-Reply-To:From:To:Cc:References; b=z/cvJzYdz5+anio3TbCRQyqLX4lipu2VrQFm4+gC4uGgIZLgBVPf0JfsbQy9Jb8238eRRKnZVRnUy4fSZLxZGw6MGsefnzaqoJfEkgw3BoVK6Fr0fPUBnwUMpl0syWtxGY47aB31Lmwm7kbwxJ1WBkNIQBjMKSzE7rH6Sn/nLKahlkKsEwSyfREM7N6mfUEiM0AZB3nBfRn37dtx64uWxUOXm/nIF7gD7GyYNuWNJQjaOBM1kLjgtegkb/dqUTlTMAnQpIB3JFkMEyI2xioLVrCeA1rg1oLEWc7I2dsKz+Osa4bCdljN7KYN8uJPXRnpZJk7cuu0SCsNZiZvZl5cmQ==
ARC-Authentication-Results: i=1; mail.protonmail.ch
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=miliangchuan.cn;
	s=dkim; t=1798883805;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=64NbfU1C/FXtWs57leLOKzNV0p4a8bqTqnzGR/+PEP4=;
	b=UZnNkRwtXAybnB//QvlCugZaUu1orpNrKySyJk8y9qaQQZkXXRbRXXWgLaxr7NV7JCTl/o
	qRO8wrk5I18cQvbZ94wsrrSl1fVXYmejykTr3L+tdt7Zbc/uzqt/TolpM0OtBQbwfoMsAA
	iAgXFbOeeYw8B1tybJPlY8X/gJf99pA=
Date: Sat, 2 Jan 2027 17:56:26 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [PATCH v2] thermal/drivers/mediatek/lvts: add missing fields for
 mt7987
In-Reply-To: <20260312202433.39092-1-linux@fw-web.de>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
From: Liangchuan Mi <dev@miliangchuan.cn>
To: Frank Wunderlich <frank-w@public-files.de>
Cc: "Rafael J. Wysocki" <rafael@kernel.org>,Daniel Lezcano
 <daniel.lezcano@kernel.org>,Zhang Rui <rui.zhang@intel.com>,Lukasz Luba
 <lukasz.luba@arm.com>,Matthias Brugger
 <matthias.bgg@gmail.com>,AngeloGioacchino Del Regno
 <angelogioacchino.delregno@collabora.com>,linux-pm@vger.kernel.org,linux-kernel@vger.kernel.org,linux-arm-kernel@lists.infradead.org,linux-mediatek@lists.infradead.org,Daniel
 Golle <daniel@makrotopia.org>,Laura Nao <laura.nao@collabora.com>
Message-ID: <179888380487.7.9184061004147008858.1909624436@miliangchuan.cn>
References: <20260312202433.39092-1-linux@fw-web.de>
X-SimpleLogin-Type: Reply
X-SimpleLogin-EmailLog-ID: 1909624439
X-SimpleLogin-Want-Signing: yes
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20270102_015649_865716_FB64FC6A 
X-CRM114-Status: UNSURE (   6.95  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.8 (--)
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
X-Spam-Status: No, score=-7.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Frank,

I tested the two additions from your v2 on an MT7987B router, and the
driver does not crash. I used the latest driver from the thermal tree
with your patch, built as a module and loaded on a 6.12 system, so it
was not a full new kernel.

I also found that gt_calib_bit_offset should be 24 instead of 32. I sent
a separate patch on top of yours and Cc'd you:
https://lore.kernel.org/r/20270102-mt7987-golden-temp-v1-1-3ccb35602a3b@miliangchuan.cn

Thanks,
Liangchuan



