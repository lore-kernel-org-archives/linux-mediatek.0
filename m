Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 822E7606A32D
	for <linux-mediatek@archiver.kernel.org>; Wed,  9 Dec 2026 00:05:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=D5KoQywK;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DLz2CwVv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=vS/m9M647Is7luwGhnwlw7zQ6npPV7t4lD9jA3cyqPw=; b=D5KoQywKzRgl6d
	QUlugDSqepP99TfJDFIBCihKoSkR6fLwWcgSjbx3/BSLVTEWT54ofIDb1dNZjZXs4jEKXsd5PA9i3
	klZ+1b8wGm7CXma+cbfc6guF49bjG6yKAfjnnmd1D+145i51RBGHqBLnUe5up9zDvEdhXB9AaBokh
	uXX62QYy5V3rz4tdBjZ6pNBOP1OvI5sTILA4GMIOV7/sEyDVt8BRg/2P5uLb9YYMlrBEeNXQr5kDn
	cXWmpvPIoAcmtG/ANAMMpOFxtB/Hn0vRmXBg9skGrA6tpHr9ozmN4C1k1XCxe5SjIQ+DgwLURLwiT
	Ft9kex1QEziHUoIhfkFQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb5BT-0000000AbZw-40sK;
	Wed, 09 Dec 2026 00:05:23 +0000
Received: from mail-qk1-x736.google.com ([2607:f8b0:4864:20::736])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb5BR-0000000AbYv-0BWB
	for linux-mediatek@lists.infradead.org;
	Wed, 09 Dec 2026 00:05:22 +0000
Received: by mail-qk1-x736.google.com with SMTP id af79cd13be357-94958650b09so36736285a.1
        for <linux-mediatek@lists.infradead.org>; Tue, 08 Dec 2026 16:05:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796774719; x=1797379519; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vS/m9M647Is7luwGhnwlw7zQ6npPV7t4lD9jA3cyqPw=;
        b=DLz2CwVvEUtTBw2at5HeH6MvVpMOFBw6zzmFd/xBDwIetp0eepw6wh2bu/VaAJajwM
         YWfhf9rwVFur1p+txUbnvKkp9lIARzvb/SUfMWJzFtqQGk0maLHZ37NX47jMd8VMhvDw
         d12qxyn7BGTaF8KtGT7DKp5LddSbLqVgI5VGsNDOazguXfZf7oSy6VOGq6HcVEEEjS/T
         nz9/4dXJBrkGZ9a+MmrI6BROiH4NLTa9dk/EZ0vjkmQGqjxGLjIr6kjyQBK0HtIaWPIL
         DfQkzIWCy2pTE1hDDR/KlqyTG6zCYCpIqG9LpPEHs7/0RBdYsfDQw/rusmfg6YZDzoKq
         XHQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796774719; x=1797379519;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vS/m9M647Is7luwGhnwlw7zQ6npPV7t4lD9jA3cyqPw=;
        b=sA3qdpGwNxqkE0hifc7E5LeoOgwL/23UqZQI3oRYN7Fme/cJsoDMMPXz3JqZTuMu+D
         MR3knK4FnfRSz9eh2YfzVdXx920ghSFJKWv5O5LeMyJdc/Ysd/tmPkxEl5/YfuiY9+qK
         XNU2dadF69EPVqKgowvoGG5rfDECqgrz+XMFficsb8BBR1bgp45L9LMkW42vnmUq1gc9
         +v2nEG8hvYweJBpTMPwiUqU+9QyOqGz9YF7bIzFb/wVg35TfvUj1XhtRJyYnliBAn0UH
         zyI5FBSsc+zSk+t+kg5LgpLhy/5+oBA7yZhkfT4Dd+dMzMhfriWEL3vKWugOR8edXNth
         AFoA==
X-Forwarded-Encrypted: i=1; AL+hErGDcy2Rxy8hgcPeTnHefF04iZUsvWedBKtW5UOZivjdLcmwq5dX6njWj6WUoaqokYs9GdPZBJ4TSXUQ7mGSgA==@lists.infradead.org
X-Gm-Message-State: APuU4Z+ZtX8JZKhLnXdlhbQqLlI5TKytMYTvZMxvnoSZeaUwfh3ixJ4j
	T3aYviN0ByIKQo5xZc8PuyDIYUiRdmeruw5Gk+9/h7wQ3dLe+2D1I/X1+xjHsCSHqn4=
X-Gm-Gg: AZFdTZdkL8twJgYPThWy2ALyRbZC7WX1odol8Cl6pdGomXNFdBHed+XEfEbGDuG8mY/
	oqyh4pWJPeuoVDfel0uvJ/pZGNiy5M0nJ7PFY7EjrSyB+jgYAsdRNX63htR81ZIzEjrbEXi8WFQ
	G06JtPApJuEwleWLK27syy5fRcBHqhwzlcHzVMNPux3XuccOumLzL1VbxTVvqblXYGw3R2FTzik
	5LZ/1TrEiTtyCHFkxvd3I/KDNqnCUhqjwx+8pGQzJtDScIhYsQwmTYwrBPnxqRAvkfXHQyGY+F3
	ZyiY2j9fBzkEWtq7o2VKs0qqyJbDKgbZ4Fu6httsnHnwN29n74k4VtMi7CSIeOilhoNFl9jcz54
	jxsrPVBY/BuqK7K1UwJeNOYLE3DH/WzoojS+5TiofLk+e9NGeUR7t45XhQjhuk7+Dhp78ykUJjB
	Hd2DFE+yhTCcw1f/sVsxVggSHlk3sPCwjz8AhiTYn2qDdwnEkfBkxdUM2fFOVWObBMX/dbCEyzG
	3cVK9i5hZO6CSxD/OPQTa20jhBzlTFygtjOKgpDEi+k/9h/jODwy5zZHOaorIg1hllocdOW1eMV
	r2lXECZK6OYXJl6B3ts1al1mbOT/Yq9UD2WRzA3S3J/e68VGoAYl2p6/9vhWUlFvb+QvhxaOAJR
	bOLZsD+V5ullW0Uvq8O4kuSnt6cVLha7jeSGJkSOhCVbvU9QBj9Y=
X-Received: by 2002:a05:620a:2b96:b0:949:7b15:95c9 with SMTP id af79cd13be357-94ac2f4276emr190193985a.39.1796774718982;
        Tue, 08 Dec 2026 16:05:18 -0800 (PST)
Received: from ?IPV6:2600:4040:5abf:f200::9dd? ([2600:4040:5abf:f200::9dd])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ac43f90cbsm45521085a.15.2026.12.08.16.05.17
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 16:05:18 -0800 (PST)
Message-ID: <1890c707-ff83-417f-ae56-a94f5dfdb321@gmail.com>
Date: Tue, 8 Dec 2026 19:05:17 -0500
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v9 02/13] drm/mediatek: Implement Display Stream
 Compression support
To: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
 chunkuang.hu@kernel.org
Cc: p.zabel@pengutronix.de, maarten.lankhorst@linux.intel.com,
 mripard@kernel.org, tzimmermann@suse.de, airlied@gmail.com, simona@ffwll.ch,
 robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 matthias.bgg@gmail.com, jitao.shi@mediatek.com,
 dri-devel@lists.freedesktop.org, linux-mediatek@lists.infradead.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, kernel@collabora.com,
 justin.yeh@mediatek.com, jason-jh.lin@mediatek.com
References: <20260916110825.102631-1-angelogioacchino.delregno@collabora.com>
 <20260916110825.102631-3-angelogioacchino.delregno@collabora.com>
Content-Language: en-US
From: Haipeng Lin <jimmie.lin@gmail.com>
In-Reply-To: <20260916110825.102631-3-angelogioacchino.delregno@collabora.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_160521_117328_8E3A61EE 
X-CRM114-Status: GOOD (  14.15  )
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
X-Spam-Status: No, score=-4.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 9/16/26 7:08 AM, AngeloGioacchino Del Regno wrote:
[...]
> For the time being, even though the latest MediaTek SoCs do
> support DSC v1.2, only DSC v1.1 pre-scr support is implemented
> as an initial contribution (which is rather big, and 1.2 would
> make it even bigger - but that can anyway be implemented later).
> 

[...]

> +static int mtk_dsi_set_dsc_params(struct mtk_dsi *dsi)
> +{
> +	struct drm_dsc_config *dsc = dsi->dsc;
> +	struct device *dev = dsi->host.dev;
> +	int ret;
> +
> +	if (dsc->bits_per_pixel & GENMASK(3, 0)) {
> +		dev_err(dev, "Fractional bits_per_pixel not supported\n");
> +		return -EINVAL;
> +	}
> +
> +	if (dsc->bits_per_component != 8) {
> +		dev_err(dev, "%u bits per component is not supported\n",
> +			dsc->bits_per_component);
> +		return -EINVAL;
> +	}
> +
> +	dsc->simple_422 = false;
> +	dsc->convert_rgb = true;
> +	dsc->vbr_enable = false;
> +
> +	drm_dsc_set_const_params(dsc);
> +	drm_dsc_set_rc_buf_thresh(dsc);
> +
> +	ret = drm_dsc_setup_rc_params(dsc, DRM_DSC_1_2_444);
> +	if (ret) {
> +		dev_err(dev, "Cannot find DSC RC params\n");
> +		return ret;
> +	}
> +
> +	dsc->initial_scale_value = drm_dsc_initial_scale_value(dsc);
> +	dsc->line_buf_depth = dsc->bits_per_component + 1;
> +
> +	return drm_dsc_compute_rc_parameters(dsc);
> +}[...]

Hi Angelo,

I ran into a related issue on my MT6835 tablet with BOE/HX83102J panel.
mtk_dsi_set_dsc_params() right now always overwrites dsi->dsc even
when the panel driver already populated its own RC parameters.

The panel on this tablet hardcodes its own PPS/RC table instead of
taking a standard PPS packet from the host. Its expected table matches
DRM_DSC_1_1_PRE_SCR (except range 14 max_qp = 13) so neither the 1_1 or
1_2 helper tables match the hardware.

Would it be possible to skip the drm_dsc_set_const_params() / 
drm_dsc_setup_rc_params() / drm_dsc_compute_rc_parameters() block when
the panel already supplied them, e.g. if (dsc->rc_model_size) return 0?

Perhaps that could keep the current behavior intact for panels that
only fill in basic geometry while allowing panels with fixed/custom RC
tables to use their own without clobbering the SoC encoder side.

Thanks,
Haipeng

