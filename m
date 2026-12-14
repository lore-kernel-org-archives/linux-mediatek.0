Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCCFE606A31D
	for <linux-mediatek@archiver.kernel.org>; Mon, 14 Dec 2026 11:07:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=q3ZNr7bz;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SPfFcdIl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=dY3gsewRBRZrFnUrDBp51Ttk1YNWMH8gp9UGDVFkBuw=; b=q3ZNr7bzesxtEW8MAiYspNqfoK
	o4VydUqm1asvy8h8yI88pzuHAh5Y6AHLYnEM63zprwVcBSVPZjJ0z+lbYrT2WvDa2aywzXl5aAPjl
	KC4XKCaFbE57HugWp+ycB0BJFpFV9lcM5HonbMg5gsItWtjfHuiler2KT/7uCidnvJZgPUXF0tAzB
	8/5S4y06Rxr9/SzX/jLtMekJlIER5n4JaxmMYAGQJaEitXEKJCG6mrsEKvK9QTrtPI1bum9seisrX
	StJFm/hZzLD/m92WXE8TaqXU0FR3Cuq/2UXtg79tKN/RVboLf1Xs5blrbxVKEa+gyHIInOZYcJIKd
	pa5rEpcw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd3te-00000007Fei-1zIg;
	Mon, 14 Dec 2026 11:07:10 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd3td-00000007FeM-1bPj;
	Mon, 14 Dec 2026 11:07:09 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 0E56144915;
	Mon, 14 Dec 2026 11:07:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 42F201F00936;
	Mon, 14 Dec 2026 11:07:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797246428;
	bh=dY3gsewRBRZrFnUrDBp51Ttk1YNWMH8gp9UGDVFkBuw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=SPfFcdIlEdCafqWakrWJYx62F2MHwa5p9tCk3NmSwoXf5olG/arbHOARuEORJOFZ/
	 NU1y7v9VGlf0JIg7Ut6hh9nytfEuTnM1ZpTTp4iYyEQvpvMHltLHZ1U1tMGE5EBgHk
	 Smns6NEOkW7mzM9glQRVnJzuB3q3JIIPRwPzCmChNmiDL5oG5Zcv78jkXJzp94qu3F
	 6XDUPYxDzbiGJfFrOHTfX9BmbkgOspTUQ7HTt0BmOLxgFJCpcQwnuOKtWcyOqAje1U
	 9xRNmiiyAmg5gmhuXa1Asrpm9Jd9E4VZp3nPeaCsnA+nI2NizhWIHY0kJUgKNt8hNI
	 XJociQ0KPLhpA==
Date: Mon, 14 Dec 2026 12:07:06 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: arm-soc <arm@kernel.org>, soc <soc@kernel.org>, 
	linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, matthias.bgg@gmail.com
Subject: Re: [GIT,PULL,1/2] MediaTek ARM64 Device Tree updates for v7.5
Message-ID: <20261214-pompous-kickass-shrimp-3dba48@quoll>
References: <20261201100951.13041-1-angelogioacchino.delregno@collabora.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261201100951.13041-1-angelogioacchino.delregno@collabora.com>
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
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PULL_REQUEST,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 01, 2026 at 11:09:45AM +0100, AngeloGioacchino Del Regno wrote:
> The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:
> 
>   Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)
> 
> are available in the Git repository at:
> 
>   https://git.kernel.org/pub/scm/linux/kernel/git/mediatek/linux.git tags/mtk-dts64-for-v7.5
> 
> for you to fetch changes up to c9b3683042200620c60d4b89c4a95628f676d9c4:
> 
>   arm64: dts: mediatek: Move watchdog disable external reset to chromebooks (2026-11-24 15:28:36 +0100)
> 
> ----------------------------------------------------------------
> MediaTek ARM64 DeviceTree updates
> 
> This mainly fixes a couple of issues in the currently supported
> MediaTek SoC and device(s) devicetrees, and starts adding some
> support for one new machine; in particular:

Thanks, applied

Best regards,
Krzysztof


