Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A8C4606A31A
	for <linux-mediatek@archiver.kernel.org>; Mon, 21 Dec 2026 20:20:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qTqNuI+d;
	dkim=pass (2048-bit key, unprotected) header.d=squebb.ca header.i=@squebb.ca header.a=rsa-sha256 header.s=fm2 header.b=npmyXzVE;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=q8HFULUP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Subject:References:In-Reply-To:Message-Id:Cc:To:From:Date:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=BSqbWcgGMblA8FPPEku0FkPUR7S5tOaBu0xJVQr97WE=; b=qTqNuI+dkpQpbR
	j3fhshITq9xl1PfXGCo8jnte/pbXqgAsstm6f60jvARvQY5D8Fc5h6sFh1tEl8yUV8CExqMn1ZQih
	uSy9iVlC89ZK+WsXAb6srv5jKrWxFYA+N7LAnbnFZ7d9iAXOi4EqwKj7fCgj1gqOirI8ohEb1dSbL
	x7OAI/DerlYYsaIH7fayTNRxfKZbBmyfctQyocestVRwd+ogSzZ72gbbU6NROWDy3/jmQuOa+7iZf
	5OQ/QawLKOM9tFW6JNhQJD7RQr4K0GA0UZ/0NqMtY+jzI8At0GT3xzj6ZYi/vhwvMJ/LHPOJ1H2ob
	BX+Eo+HXXH5icPTogkvg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfjsB-00000009B3u-3Dhp;
	Mon, 21 Dec 2026 20:20:43 +0000
Received: from fhigh-b8-smtp.messagingengine.com ([202.12.124.159])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfjs9-00000009B3Z-2fqQ
	for linux-mediatek@lists.infradead.org;
	Mon, 21 Dec 2026 20:20:42 +0000
Received: from stl-compute-04.internal (stl-compute-04.internal [10.204.2.64])
	by mailfhigh.stl.internal (Postfix) with ESMTP id A452B7A01BF
	for <linux-mediatek@lists.infradead.org>; Mon, 21 Dec 2026 15:20:40 -0500 (EST)
Received: from stl-imap-02 ([10.204.2.93])
  by stl-compute-04.internal (MEProxy); Mon, 21 Dec 2026 15:20:40 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=squebb.ca; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm2; t=1797884440;
	 x=1797970840; bh=BSqbWcgGMblA8FPPEku0FkPUR7S5tOaBu0xJVQr97WE=; b=
	npmyXzVEkUPOzFivdFWIa/rMOEdvul1+rw7X6jeuTtHg+7P0Cq27B9Rh88l27Qky
	3+pSvT6sfxdX6KLqc2mZ/lipShk4RRqi+CfVBrj1j4TglMcgBkrYlybEFaw11NM/
	evBRj/x5JdCPxIkgNEObeGAWCfswa59eciQW7SSDbNJBDKcg04in8v5spoqlOJl5
	DNS6213HC3jsUZ04wS0nIcAwc9wzJ/S4TSZRWgbejQPxGRpyFNytWLFyKYzhENWC
	QwQ60oKHBD+lVZIE4BIRQcab01sFaQ4IWngOWuo2+b2LKOdnz4J7WHmaMwNZR3QL
	aDe5s4n+ZN9di+4SSCNHlQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797884440; x=
	1797970840; bh=BSqbWcgGMblA8FPPEku0FkPUR7S5tOaBu0xJVQr97WE=; b=q
	8HFULUPtQjS2V29BCTeX3T1rSOW2QHvUtQ3B1BuXLhGn3oKnHeHCai7/U40ojYgD
	GeVEL+C2n4jcd9N2VdfmLDTwT72tdCwsS5GJNgrS/7sss/9do7HRZ97wDbBX8NTY
	Yb6huq9u7UAMk5fWlSKsTAPxFyzrAB23fzOc+wD+eOhIZsy5Jusr/GnNCpM0UZ+y
	iPayCgx/s+oMYjQjOwxCX9H+3ksaOAUEBHH9ZRW7D2QxKJpFILLFl2HBcf8VCKzn
	3nYmHzMo9oT2Tq4wyvraYsBL6HQ+xTHPpPqRTR+iplEJECsmxo4BrsBiYfO16kpF
	bwkLEsfIF8Nf3qFlOUt+w==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=squebb.ca a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797884440; d=squebb.ca;
	mf=PG1wZWFyc29uQHNxdWViYi5jYT4=;
	rt=PGxpbnV4LW1lZGlhdGVrQGxpc3RzLmluZnJhZGVhZC5vcmc+;
	s=fm2:rsa-sha256:MpLJapi5k/ze6D6cqDF48U3I3qBYNntpKHgJtQpbQRn/LiP
	CaqYnmGcqbID2Ea1rrMScJj8yS74jhQRXE0niKpf27EiqvIup380ia5GPDpdSRC+
	piExwW+2DrLKKpY3a23mtzM1XBerGQ0HKkE/16WNSlNyOJxGjAwHEQ/McskmN1Zp
	dwQ0v+j/s+lIuMhWTi4wGckthF9uWzvWDnFFZ1D/SrqWp0TFd8k6fVe1hjrhvXKb
	qpVn7EbM4/xzaH0Lrmvu4K1TI77hRrjRefDnlZe8HAwHVAMn845vDyLASXJHfgjb
	dndkGvY1Lctm850IO3cNhgnViO7GEyUV9J6m1sA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:ekeWcn6RWNLU4O/9Hha3G5xbGI6gesNB94cDDSqyDWk=:eitCzRYmUn4F9Q2zHuU8+UpLXyfYntbk7x2yiuJyN1Q=;
X-ME-Sender: <xms:GIopa9lm5F40F2sXM7hiVRl76LuggI_eeCTNkTJ_TSXNNvvFp3Su6w>
    <xme:GIopazqUQXXqNGnjTQxqvgrfwlBklBWbUc1YFn-lZMHFrPwjIeHoUUWsJq_T9z7LN
    WLBObieGCcZ3fScs-8QsLBKbpuf_79DmoIhaZ2FdLNyynStaNOySweu>
X-ME-Proxy-Cause: dmFkZTGde6cTVzILeNhEke5KXQTH+EhocBA/vJea1FxVD8Wa671bWglSVNtg7qkq1huT8G
    N4ntG+idlx110Sq0MNmxHRSo5Hw3bOGMEyObpJwSFsNO99tWSQ1l0zVBz19ySGN4mEm62X
    hx+lf8ljTXAJZuM9hYC57blWf8RvsUlv52U54+ZYihhhxlSHe/h7/OCfS/1FSwDkEf+xK/
    vZvfiDa9sEtkUGUV+AxNK/Cm+fsjChUzCMef2Sq6UsGLpKzKR3p+ZyzTzanuFesn+I3I0t
    3OMyt9QZXyxufh1HF3ISSG5ZaQmArOxWHntmO435YPJOPDJHwtJXBm7R2L8zBrktbfw8ic
    f0EEP/yvvV/3fbIavaB3hfqLXFHR+KgE8OqekHaGUFiu4stedTiiJ+y1MfNLtNGzO1Dl8V
    0NdFnPGOW008+CYYOL6b74Hz7nd3Dajmp5uXlxHq8TSGwvP3EPAxkE1k2VBwq5ZSApBT3R
    DwxyN2qfVfsI3p5lsyvv1l9aNNeFgPHqjyo8PgGrk8eLOoMQUl5PshuSq3N+rH6IyzIHAG
    7Z37/69UCzV7eRAv5MJw7TZlYjNKc/Y6Lu/ym/BkrBeO3OJo7cFejQX5FYXAwLVrfjbdoC
    Ts5IyNyj2FrYLAdjrCALCMLO/vbrwFxBT1YnaWxpqYjcd2mhTwU6G1ZhPE6A
X-ME-Proxy: <xmx:GIopa1xJXQH_1ZIFSOIrwgqt5ZXje5MQ6qSyC_KlhoGhnxbmvYm8NA>
    <xmx:GIopa7Rbc6anY-G7hGXx-8euWGxRpR6VFcy47L6XpBfw0jTA0ZIMXA>
    <xmx:GIopa6IsMrm-G2H3SliF9D7WeM5_NuVCK0WO3Q_h8qlpU0YIR6Ed2Q>
    <xmx:GIopa6WdQFL2iJu39sQnYzCl5T-32GFazI7eOXClZexEh-yfhUZIPQ>
    <xmx:GIopa1-TuUH0q1E0gO7x_JwB280wLg_tex0UV1hi6v09t_Mmm5vaGlMp>
Feedback-ID: ic2b14614:Fastmail
Received: by mailuser.stl.internal (Postfix, from userid 501)
	id 1C38D2C0008C; Mon, 21 Dec 2026 15:20:40 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-ThreadId: Ax_zHfSmUSJN
Date: Mon, 21 Dec 2026 15:20:19 -0500
From: "Mark Pearson" <mpearson@squebb.ca>
To: "JB Tsai" <jb.tsai@mediatek.com>, nbd@nbd.name, lorenzo@kernel.org
Cc: linux-wireless@vger.kernel.org, linux-mediatek@lists.infradead.org,
 Sean.Wang@mediatek.com, Quan.Zhou@mediatek.com, Ryder.Lee@mediatek.com,
 litien.chang@mediatek.com, Charlie-cy.Wu@mediatek.com
Message-Id: <8ab63fc7-8691-43f6-ae2a-3c6ca1cbe2ea@app.fastmail.com>
In-Reply-To: <20260909055750.929102-1-jb.tsai@mediatek.com>
References: <20260909055750.929102-1-jb.tsai@mediatek.com>
Subject: Re: [PATCH] wifi: mt76: mt7928: only do CLC hw type sanity check on MT7925
Content-Type: text/plain
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_122041_726559_10A9357D 
X-CRM114-Status: GOOD (  20.70  )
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Sep 9, 2026, at 1:57 AM, JB Tsai wrote:
> From: Charlie-cy Wu <Charlie-cy.Wu@mediatek.com>
>
> mt7925_load_clc() is shared by MT7925, MT7927 and MT7928 (0x7935 is
> folded into 0x7928 in pci.c). The hw type sanity check it does on every
> CLC region is MT7925-specific twice over: the encap bits live at
> efuse offset MT_EE_HW_TYPE (0xa71) in the MT7925 layout, and only
> MT7925 CLC blobs carry that hw type in their t0/t2 header. On
> MT7927/MT7928 the driver therefore reads a byte that means nothing on
> those parts and compares it against a header field that was never
> populated, so a mismatch silently skips every CLC region and leaves
> phy->clc[] empty - no country/regd table gets installed at all.
>
> Gate both the efuse read and the two header checks on is_mt7925(), so
> MT7927/MT7928 accept the CLC regions from their own firmware as-is.
> No functional change for MT7925: PCIe still reads 0xa71 and filters by
> encap type, USB still runs with hw_encap = 0 as before.
>
> Fixes: 356b39285559 ("wifi: mt76: connac3: refactor CLC header type 
> validation logic")
>
> Signed-off-by: Charlie-cy Wu <Charlie-cy.Wu@mediatek.com>
> ---
>  .../net/wireless/mediatek/mt76/mt7925/mcu.c    | 18 ++++++++++--------
>  1 file changed, 10 insertions(+), 8 deletions(-)
>
> diff --git a/drivers/net/wireless/mediatek/mt76/mt7925/mcu.c 
> b/drivers/net/wireless/mediatek/mt76/mt7925/mcu.c
> index bd63789ab8f7..bf2cb6172cc8 100644
> --- a/drivers/net/wireless/mediatek/mt76/mt7925/mcu.c
> +++ b/drivers/net/wireless/mediatek/mt76/mt7925/mcu.c
> @@ -855,7 +855,7 @@ static int mt7925_load_clc(struct mt792x_dev *dev, 
> const char *fw_name)
>  	if (!mt7925_regd_clc_supported(dev))
>  		return 0;
> 
> -	if (mt76_is_mmio(&dev->mt76)) {
> +	if (is_mt7925(&dev->mt76) && mt76_is_mmio(&dev->mt76)) {
>  		ret = mt7925_mcu_read_eeprom(dev, MT_EE_HW_TYPE, &hw_encap);
>  		if (ret)
>  			return ret;
> @@ -906,14 +906,16 @@ static int mt7925_load_clc(struct mt792x_dev 
> *dev, const char *fw_name)
>  		if (phy->clc[clc->idx])
>  			continue;
> 
> -		/* header content sanity */
> -		if ((clc->idx == MT792x_CLC_BE_CTRL || clc->idx == MT792x_CLC_REGD) &&
> -		    u8_get_bits(clc->t2.type, MT_EE_HW_TYPE_ENCAP) != hw_encap)
> -			continue;
> +		/* header content sanity, only MT7925 encodes hw type in CLC */
> +		if (is_mt7925(&dev->mt76)) {
> +			if ((clc->idx == MT792x_CLC_BE_CTRL || clc->idx == MT792x_CLC_REGD) &&
> +			    u8_get_bits(clc->t2.type, MT_EE_HW_TYPE_ENCAP) != hw_encap)
> +				continue;
> 
> -		if (clc->idx != MT792x_CLC_BE_CTRL && clc->idx != MT792x_CLC_REGD &&
> -		    u8_get_bits(clc->t0.type, MT_EE_HW_TYPE_ENCAP) != hw_encap)
> -			continue;
> +			if (clc->idx != MT792x_CLC_BE_CTRL && clc->idx != MT792x_CLC_REGD &&
> +			    u8_get_bits(clc->t0.type, MT_EE_HW_TYPE_ENCAP) != hw_encap)
> +				continue;
> +		}
> 
>  		phy->clc[clc->idx] = devm_kmemdup(mdev->dev, clc,
>  						  le32_to_cpu(clc->len),

Confirmed that this is needed to allow the MT9728 Wifi device on my Lenovo Thinkpad T14 AMD G8 to work correctly.

Tested-by: Mark Pearson <mpearson-lenovo@squebb.ca>

Mark

