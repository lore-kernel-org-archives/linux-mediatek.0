Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E2F4606A327
	for <linux-mediatek@archiver.kernel.org>; Mon, 14 Dec 2026 12:26:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=G8o2z53I;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=VGSzRWAy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=XJi+Xea5GBLR6ad+QfdbcoHeQ7oODRZ+GBOJqblMasI=; b=G8o2z53Ip9ueL41n7nxF4/F2hY
	AvZrXtlU82jEgU7y7j7sIHbMC4byk1uicbGSWzRwKLEAtGY1/yKtb8Ta0ZmbnuRh18MBlesm+95zI
	TNt6Wr7M8WDDMScNrTjtqCMWfXpZ5z1ijbEJg7gzWYN+t/XNwXSjQBly53ZYgAArI7rltdakOSQ1X
	LVork0JKDH9Iu7IdORffG62T/PqU5MgufeHIO8cTE1+oysFeBy7vCDv9qgdwib7P1/NjBs872Rh9s
	Snkv7MGc/P2g1brqUjwcPIPbd9gKqnnmAqYGS4eiJdZhtMDni3FIRPLGllCpCxoCMASURUvEbQF6O
	NN07DLlg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd588-00000007TCz-3CY1;
	Mon, 14 Dec 2026 12:26:12 +0000
Received: from sender5-op-o14.zoho.com ([165.173.182.14])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd585-00000007TBi-2qoY;
	Mon, 14 Dec 2026 12:26:11 +0000
ARC-Seal: i=1; a=rsa-sha256; t=1797251162; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=CEwNI6Wqtjtzgm2KQLcTOCyBkPl50XA0osL5nnyMjh1JURTkGFclmkdfXoEgk9TW55q8qH0BEKiY7SM6SaGroXZTRLzrOoFofaNZxTZHzx6BzZrKaBT3iLymd7bCIpUS+rthfgBwaTxk1t8uOSk3yLs6oUeuA9o+mE4D5h94YJ4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1797251162; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=XJi+Xea5GBLR6ad+QfdbcoHeQ7oODRZ+GBOJqblMasI=; 
	b=b05r/Unjeuj5PEG9g/5lk/1n9WWqkRS4rhW7Q463KQaIy9AGpMvL1Nhr+T5v0ibDqn5GRe5DSS+kmO7eYYmif0bXXHeSZxWCVbBVOFfvZ1gU1xGLkgbdk7CSBc2kiFUfN+aPHKfjg//bu9Wf82NNLL3O+eh1xvb51aF1EV3cETc=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=collabora.com;
	spf=pass  smtp.mailfrom=nicolas.frattaroli@collabora.com;
	dmarc=pass header.from=<nicolas.frattaroli@collabora.com>
DKIM-Signature: a=rsa-sha256; b=VGSzRWAyeIyWulPAEgfoR8/VYSQcEqtqZgXklZ0KIBcIja93j/5IeH5usT2TCa3AAwXRZvCMwsumTn+J3uIGNu4hlFAxvW+etTJiN73BZeljJF2OTtNlE2CoHRK42H9Vu+VfKRLdFv7/itAjqVSsXU6/FWsnf/xsWgbt9RJ1OSQ=; c=relaxed/relaxed; s=zohomail; d=collabora.com; v=1; bh=XJi+Xea5GBLR6ad+QfdbcoHeQ7oODRZ+GBOJqblMasI=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1797251159762988.5825279971237;
	Mon, 14 Dec 2026 04:25:59 -0800 (PST)
From: Nicolas Frattaroli <nicolas.frattaroli@collabora.com>
To: Ulf Hansson <ulfh@kernel.org>, Matthias Brugger <matthias.bgg@gmail.com>,
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
 venkat.yadlapati@yahoo.com
Cc: linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org,
 phone-devel@vger.kernel.org, Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Subject: Re: [PATCH] pmdomain: mediatek: mtk-mfg: Fix the size of the nvmem device
Date: Mon, 14 Dec 2026 13:25:54 +0100
Message-ID: <xXEs2_9tQVCNntLLbwd9Og@collabora.com>
In-Reply-To: <20261213-aries-mfg-nvmem-v1-1-9d0f6072312f@yahoo.com>
References: <20261213-aries-mfg-nvmem-v1-1-9d0f6072312f@yahoo.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 7Bit
Content-Type: text/plain; charset="utf-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_042609_782236_60438A07 
X-CRM114-Status: GOOD (  21.97  )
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
X-Spam-Status: No, score=-15.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sunday, 13 December 2026 09:32:48 Central European Standard Time Venkat Yadlapati via B4 Relay wrote:
> From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
> 
> The nvmem device is registered with a size of 4 bytes, but its only cell,
> the shader present mask, is at offset 0xd8 of the shared memory. The
> nvmem core then refuses to read the cell with -ERANGE.

I don't see how this worked for me but wouldn't work for you, so
I'm pretty sure the difference here is that your DT is doing
something differently.

Plus, I don't see how you can get -ERANGE from a read from the
nvmem cell. nvmem_reg_read and its children don't have it,
and I don't see it in its parents either, e.g. nvmem_device_read.

So please elaborate what's going on here, because currently this
looks like a sensible-sounding but incorrect change.

> 
> Make the nvmem device cover the shared memory, as its read callback
> already expects.
> 
> Fixes: aeb6d7c676f9 ("pmdomain: mediatek: mtk-mfg: Expose shader_present as nvmem cell")
> Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
> ---
> The shader-present nvmem cell is at offset 0xd8 of a 4 byte nvmem device,
> so panthor's read of it fails with -ERANGE.
> 
> Found while adding the MT6983 (Dimensity 9000) GPU of the OnePlus Pad.
> 
> I used an LLM-based coding assistant to help write and split this patch.
> I reviewed every change and tested it on the OnePlus Pad.
> ---
>  drivers/pmdomain/mediatek/mtk-mfg-pmdomain.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/drivers/pmdomain/mediatek/mtk-mfg-pmdomain.c b/drivers/pmdomain/mediatek/mtk-mfg-pmdomain.c
> index a52e71b3912a..e6e4be81016c 100644
> --- a/drivers/pmdomain/mediatek/mtk-mfg-pmdomain.c
> +++ b/drivers/pmdomain/mediatek/mtk-mfg-pmdomain.c
> @@ -888,7 +888,7 @@ static int mtk_mfg_init_nvmem_provider(struct mtk_mfg *mfg)
>  	config.dev = dev;
>  	config.read_only = true;
>  	config.priv = mfg;
> -	config.size = 4;
> +	config.size = mfg->shared_mem_size;
>  	config.word_size = 4;
>  
>  	nvdev = devm_nvmem_register(dev, &config);
> 
> ---
> base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
> change-id: 20261213-aries-mfg-nvmem-b155050b80d4
> 
> Best regards,
> --  
> Venkat Yadlapati <venkat.yadlapati@yahoo.com>
> 
> 
> 





