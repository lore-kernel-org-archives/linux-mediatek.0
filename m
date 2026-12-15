Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F7D3606A321
	for <linux-mediatek@archiver.kernel.org>; Tue, 15 Dec 2026 03:31:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=gb+oh6fp;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gkRLCf5g
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:MIME-Version:
	Date:References:Message-ID:In-Reply-To:From:Subject:Cc:To:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=BAuLnfQLQ4RhTyu7CbnHimPcaxRJx6rzjV8VAhAVodY=; b=gb+oh6fpXOdoFJEZqRsur3nees
	qxRHNz30bKfP7taj6hxMbLFiFshQTj/UsDf2UUFbwqnOyoOBq3WHnES0earZ1gjfThxz+rez6MKwU
	abe66uE31JC5UfMtGKGZMfiQVfkXdbeZU3e45DuYHrDD+QdYCYcw5BOLU+HqC5gAV8f4BDpPHIiwM
	aRGCq3XY89nfttnxWgaw2EZJiCva9Q7+lqvp5QWaZpa4clwrCjTliFhPppHvnr5s3nbM2kUEjxA3/
	EZ9QRfj7Fi1SQA3qRu+nnh9/HlLhgchTUhcmstDmK+qMfXO9zfeDlNFmF9rOV5pe4fQl/e/R2XWEw
	NXZZkMHQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdJFz-00000009XT4-0cFG;
	Tue, 15 Dec 2026 03:31:15 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdJFx-00000009XSu-1Fct
	for linux-mediatek@lists.infradead.org;
	Tue, 15 Dec 2026 03:31:13 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 678C760129;
	Tue, 15 Dec 2026 03:31:12 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CC8B71F00936;
	Tue, 15 Dec 2026 03:31:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797305472;
	bh=BAuLnfQLQ4RhTyu7CbnHimPcaxRJx6rzjV8VAhAVodY=;
	h=To:Cc:Subject:From:In-Reply-To:References:Date;
	b=gkRLCf5grqxxVyACLKBMYbtJRZGoNVGQNsF9Us6RRbhVSrq1oGFET3czjTiENH07q
	 GrdxjWikFDESISdEGcH7zyRmlFJJ8hVYsPWDZly3/eq7GjqgV6OmJMKgW9WHPqGBtO
	 Xo0/QqoElWfRsUTOOo+Siw2xmnc1qFJnc9VIv7jTu5Y9EHCmwBoJOEighgAY6WEhx6
	 FnqLQguI1ezdVcF4qM8eJem/Gh0q+Q2u0BTs/R6KaGwvugpyWfbRvaxIrCdFOenoUa
	 u5gG0WZgKHPqD6EJ0ro2OWhJKln9oVQYRY5ikCXuEcdZ5CcdMQ/CtDqAtVRQHT9qRB
	 oct7iyOQ1GgzQ==
To: iasnezhkov@gmail.com
Cc: peter.wang@mediatek.com,  martin.petersen@oracle.com,
  James.Bottomley@HansenPartnership.com,  chu.stanley@gmail.com,
  matthias.bgg@gmail.com,  angelogioacchino.delregno@collabora.com,
  louisalexis.eyraud@collabora.com,  linux-scsi@vger.kernel.org,
  linux-mediatek@lists.infradead.org,  phone-devel@vger.kernel.org,
  linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 3/3] scsi: ufs: mediatek: round scalable clock bounds
 to clk_round_rate()
From: "Martin K. Petersen" <mkp@kernel.org>
In-Reply-To: <20261207060537.91526-4-iasnezhkov@gmail.com>
Message-ID: <yq1tskf5ifk.fsf@mail.kernel.org>
References: <20261207060537.91526-1-iasnezhkov@gmail.com>
	<20261207060537.91526-4-iasnezhkov@gmail.com>
Date: Mon, 14 Dec 2026 22:31:10 -0500
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain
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
X-Spam-Status: No, score=-7.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


> ufshcd_devfreq_target() determines scale_up via an exact equality
> check against clki->max_freq after rounding the target frequency. When
> a DT freq-table-hz lists a nominal value that a PLL-derived clock
> cannot hit exactly (for example, msdcpll_d2 on MT6789 delivers
> 191999939 Hz for a 192000000 Hz DT maximum), clk_round_rate() produces
> a rate that never equals clki->max_freq, so devfreq scales down once
> and can never scale back up.

Applied to 7.5/scsi-staging, thanks!

-- 
Martin K. Petersen

