Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CCE2606A31A
	for <linux-mediatek@archiver.kernel.org>; Mon, 21 Dec 2026 04:55:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0FlIM5OF;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=wuQ/ehjV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Pn6BmAjVFuqvMVf1mgnwpIGI7+9G/8y2UXglHurBUho=; b=0FlIM5OFbjaat0Fw3UozWwJu1T
	Zt9j37y0G0OS1CJuTTr5Bk3SQiHFSD92U1gVPcQ2El6+64VpbcvWaz79Hg1Cd5qwGXJJDAjWjAbKz
	NABhcVG9q6LZlpuZrZvUtylbbDnhe3kHVapEyzBCTkg2d/CAaWzGukQoU6jCCoOkHCbRpKVxukwtM
	zOj21RZGi3EP0p2oz0h9ZbyanTy6ZKJJbqsaHRohMGPrz4ZO/R+UYFlQ/avHUVPMNd8toTfAIJodn
	7Vc7KWg/1ODrmk6DnINX/NTWZ6vXWlkRRug92vlHqFErPzzMUks2kU0LKqd/nQwlvXkd1vJvDUj53
	j5sVNjbQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfVQj-00000007B7J-311Z;
	Mon, 21 Dec 2026 04:55:25 +0000
Received: from mail-dy1-x132b.google.com ([2607:f8b0:4864:20::132b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfVQg-00000007B6Y-05KI
	for linux-mediatek@lists.infradead.org;
	Mon, 21 Dec 2026 04:55:24 +0000
Received: by mail-dy1-x132b.google.com with SMTP id 5a478bee46e88-38aa699ce1cso2290488eec.1
        for <linux-mediatek@lists.infradead.org>; Sun, 20 Dec 2026 20:55:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797828921; x=1798433721; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Pn6BmAjVFuqvMVf1mgnwpIGI7+9G/8y2UXglHurBUho=;
        b=wuQ/ehjVTO67UdgEFbGodsWxSskLMmp39dz4w4b//o920r67bZPXDx5+yxyd+4xRMh
         n88ijL8dY4G1rshCqRGXGvhEwYVMyyhnmZFb2IJ9xI7yo3q4K0U9NciN+TcM1MWV0+uu
         8sgE/YbUvZ4f2q2ti7+ClYWSxf4qio97dPG+JUlbmu+XTxc9EJe10pjVjgm+JjyqEskk
         yDgpjgG2dOIxEcRCnDPc7g3JM3TuKnpBKungoMqu1TGqRu6PR4OZvubosgwU/oYj0n2h
         JslNXg9U7ygLSLpclTUftF/a5CCe4rZc6mYbqTr7NwxyVSWa+gS2fBKcivZT86jYFi2s
         FR7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797828921; x=1798433721;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Pn6BmAjVFuqvMVf1mgnwpIGI7+9G/8y2UXglHurBUho=;
        b=27vBeRXBVuzlsFLYKUT6IKV+alza67M/xevclp7IZdlUnTCqPjC4mxSk1jltQaLL5h
         TWiv2kk46oJmUp8qFl//biZygnn7BcI7opl7lXQHOXIF5TIBKpbIL/S16Bw1yG+wHIg0
         gfa1FHiLAcGcHeREP1RObQGZIATNWdaPqZ5QLZ9rev3PLSmMRcXnRLeZI3e97VzUXpMc
         qCgoXLxAlipEYL2rry9rYPPdHm5TK5FAICMNR1dZ/PQYNdSXL3unLWheM57BUlL7XaxX
         kT84gtDnaWktJbLrGd07PBYzP+uiYvIeXry0lBfIsX8f2xG3mPmEkDZOGZ82TjNtDAbt
         tUXw==
X-Forwarded-Encrypted: i=1; AL+hErH8rl0fO7C7x4RcA9yobcFjCSOeh6UBNnj1aZvX4uE5sbs7WcSG76Pv8HIzOzUJBhDaf5cITmf1hoj6FQUWtQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uGE8ZB+2wQ/mpJbQI7DZmNVOha9IROz52AHbAr2etJItxi8l3N5
	GDmfztytPmaG3Q/779wy+EupztGJ9A5/CtvrikRj+GE4vaufiCwrVZDwwY76jyUpNiBEQg/0NxP
	+UeOBTZo=
X-Gm-Gg: AZFdTZdsBtsbLPboGphQXuJ2LqYcFbFllD8Fk+vWHJ/1EjK9UPWENcfSaTgN0c1aclo
	fFXtXAlgCVmGUqoYruwj6npbF411jo/Pwz57VQRRjsyrZhabwgUIA8NnG3jDCark/Wy0btVeQKT
	XtpCmR2vgU48PTXl4IkwlIfGblqlv9E5Tmr3g7KyLj5Bei9skZT+x36rkRlVLiqigag3f2JfGKX
	dPeX3OL0A26FjEs1lphFky3Ov2F9NsUoJ9cvGY+KWS/jcP/gYhQ+PG9AatqnPk9Lpia/Cb9Yg2B
	0HEgKzh0YhWV98XlGa5xuXlTea6OgNiPifC8euX1EyI4QHwSSnhV23BASWOKJ0Sg8xMgTzb9nA/
	y5U7SyTXYAg0LNfv+M9EHcgu1HlRuD+76M51reEsS8lzlFIkBB5+kHNUn7/7cAxTlp+r2rZ5Q0g
	VWxQi1sWlfAmUtthlTAqGkX8KAQfAnQAPdpGKg8zH/TDM2W1za7mHKDADVrvnpPdq9Fn1JeVQNO
	50NfXPKMU101D1QVUzts5d91hWSuywpc9oTuvRUgt8r7v2Q0c0ZQ5QC9+TlqeBuVmvgdvAJ6KeE
	8aRDzZq/HB1LfigEWSLGipT/T7az3C0YZCrPI+SKDekr9hioKvk=
X-Received: by 2002:a05:7301:2f86:b0:376:13e5:e8fe with SMTP id 5a478bee46e88-38a99f970e0mr7521437eec.3.1797828920747;
        Sun, 20 Dec 2026 20:55:20 -0800 (PST)
Received: from localhost ([122.172.87.76])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a392856sm20107016eec.23.2026.12.20.20.55.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 20:55:20 -0800 (PST)
Date: Mon, 21 Dec 2026 10:25:17 +0530
From: Viresh Kumar <viresh.kumar@linaro.org>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Venkat Yadlapati <venkat.yadlapati@yahoo.com>,
	Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org,
	Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>,
	Rob Herring <robh@kernel.org>, linux-arm-kernel@lists.infradead.org,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	linux-kernel@vger.kernel.org, phone-devel@vger.kernel.org,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	linux-mediatek@lists.infradead.org,
	Hector Yuan <hector.yuan@mediatek.com>, linux-pm@vger.kernel.org,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Subject: Re: [PATCH v2] dt-bindings: cpufreq: mediatek-hw: Add MT6983
Message-ID: <ayixNQ-I4h046gQ9@vireshk-B250M-D3H>
References: <20261213-aries-cpufreq-v2-1-f4e95be54491@yahoo.com>
 <20261218-idealistic-bullfrog-from-valhalla-686023@quoll>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261218-idealistic-bullfrog-from-valhalla-686023@quoll>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_205522_097630_BE3AA42B 
X-CRM114-Status: GOOD (  17.05  )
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 18-12-26, 09:43, Krzysztof Kozlowski wrote:
> 
> On Sun, 13 Dec 2026 22:20:37 +0530, Venkat Yadlapati wrote:
> > The MT6983 (Dimensity 9000) has three CPU clusters, Cortex-A510,
> > Cortex-A710 and Cortex-X2, each with its own frequency domain and its
> > own register range in the CPUFREQ hardware.
> > 
> > Add a compatible for it, with the generic one as fallback, and allow it
> > three register ranges. The other SoCs keep at most two.
> > 
> > Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
> > ---
> > I used an LLM-based coding assistant to help write and split this
> > patch. I reviewed every change and tested it on the OnePlus Pad.
> > ---
> > Changes in v2:
> > - Add a mediatek,mt6983-cpufreq-hw compatible with the generic fallback,
> >   and allow the third performance domain for it only, instead of for all
> >   SoCs (Sashiko, Zhongqiu).
> > - Link to v1: https://patch.msgid.link/20261213-aries-cpufreq-v1-1-301f6418863a@yahoo.com
> > ---
> >  .../bindings/cpufreq/cpufreq-mediatek-hw.yaml      | 23 ++++++++++++++++++++--
> >  1 file changed, 21 insertions(+), 2 deletions(-)
> > [...]
> 
> Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Applied. Thanks.
 

-- 
viresh

