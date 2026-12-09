Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7D7B606A330
	for <linux-mediatek@archiver.kernel.org>; Wed,  9 Dec 2026 12:20:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=OLI4nyIa;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=cG5dVmaf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=nhRwXI9uX4d/9/tTSwchaT2OKxfZln9IE90bxl7jAC8=; b=OLI4nyIaXgZz7k
	BEXLjMXgB0rzr0BNFouHIUwY+BRFXZ5ygHTsiABR2gdYBi/e0XNyI4hvYd7KYNMrOt0qPkripv4o8
	6QdwAEGb75Gn7Sc4VOf9ExwkzI35lBkhvWMgsN3cvbq4ROCECzZv87GFJZ2Owz5KL26ebcGUVZpR1
	oyl5lKoylAAM8cwNmibgyGqqeMTAAZtg2/w5lFddnmKO4Nr7tseZkukWTb2XqDiD+pb7EzstXapTD
	cxkwa3+Oue1TmmV+We6y2+ldBiymJRgigf1QNZJAEIfHthoUmx0cpESehXEYJv4ExY6LK+Oj/Szd+
	AWgFdfjqZ83ScQvWiyFQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbGf0-0000000ByZQ-2hTQ;
	Wed, 09 Dec 2026 12:20:38 +0000
Received: from bali.collaboradmins.com ([148.251.105.195])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbGex-0000000ByVC-29y9;
	Wed, 09 Dec 2026 12:20:36 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796818832;
	bh=97zEWiE7YQ3avb0vArMNLejEANYWPkTjzWfb1ERFyD8=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=cG5dVmafNaC3JWfg95tXAijkDa1zkhfnaI9ENwmxlpGUes+/SwJYb2q4ws2Lpl5js
	 7jcgA7QwnONmfORmZnQPWAO2IWxoLXWjyIkcGfNe2AJ9aDjQXklyZRl/tWFFALWk+x
	 KGTLmMmx+0bsyNl5cbnq4emH+tPZ25UCHY7XUdYhkXW4ThaFQxtaZac5L6BHm6tr/l
	 u3VGgI9a4ViKNh1bQFMAcHmo+qhRPEDGlXfaT7MJkgSIHFlrrKL1INyKFZLvRdaJ/F
	 kUU2w25y9f5YSOcUWKRyFzFpUZ47sZN7Qz6RzjxzR59GipEpzBihi2j8Cb+qHnl95p
	 e409yAwskF06A==
Received: from [100.64.1.21] (unknown [100.64.1.21])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange x25519)
	(No client certificate requested)
	(Authenticated sender: kholk11)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 3A1C317E0549;
	Wed, 09 Dec 2026 13:20:32 +0100 (CET)
Message-ID: <23a116cd-f489-4099-b787-0aa0678c81a9@collabora.com>
Date: Wed, 9 Dec 2026 13:20:31 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 38/46] drm/mediatek: Enable bring-up of
 multi-controller CRTC paths
To: =?UTF-8?B?Q0sgSHUgKOiDoeS/iuWFiSk=?= <ck.hu@mediatek.com>,
 "chunkuang.hu@kernel.org" <chunkuang.hu@kernel.org>
Cc: "robh@kernel.org" <robh@kernel.org>,
 "tzimmermann@suse.de" <tzimmermann@suse.de>,
 "simona@ffwll.ch" <simona@ffwll.ch>, "mripard@kernel.org"
 <mripard@kernel.org>, "kernel@collabora.com" <kernel@collabora.com>,
 "linux-mediatek@lists.infradead.org" <linux-mediatek@lists.infradead.org>,
 "maarten.lankhorst@linux.intel.com" <maarten.lankhorst@linux.intel.com>,
 "dri-devel@lists.freedesktop.org" <dri-devel@lists.freedesktop.org>,
 "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
 "conor+dt@kernel.org" <conor+dt@kernel.org>,
 "devicetree@vger.kernel.org" <devicetree@vger.kernel.org>,
 "krzk+dt@kernel.org" <krzk+dt@kernel.org>,
 "p.zabel@pengutronix.de" <p.zabel@pengutronix.de>,
 "airlied@gmail.com" <airlied@gmail.com>,
 =?UTF-8?B?SnVzdGluIFllaCAo6JGJ6Iux6IyCKQ==?= <Justin.Yeh@mediatek.com>,
 "matthias.bgg@gmail.com" <matthias.bgg@gmail.com>,
 "linux-arm-kernel@lists.infradead.org"
 <linux-arm-kernel@lists.infradead.org>,
 =?UTF-8?B?SmFzb24tSkggTGluICjmnpfnnb/npaUp?= <Jason-JH.Lin@mediatek.com>
References: <20260714114414.184512-1-angelogioacchino.delregno@collabora.com>
 <20260714114414.184512-39-angelogioacchino.delregno@collabora.com>
 <17aec3bcd6ace7f32b4196cd7d4beac7893f4057.camel@mediatek.com>
From: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Content-Language: en-US
In-Reply-To: <17aec3bcd6ace7f32b4196cd7d4beac7893f4057.camel@mediatek.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_042035_711702_875423F6 
X-CRM114-Status: GOOD (  12.22  )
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
X-Spam-Status: No, score=-8.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/9/26 10:21, CK Hu (胡俊光) wrote:
> On Tue, 2026-07-14 at 13:44 +0200, AngeloGioacchino Del Regno wrote:
>> Introduce support for actaully bringing up a full crtc path that
> 
> actually
> 

.....snip

>> +
>> +			/*
>> +			 * If this is a multi-controller path, link the follower
>> +			 * with the leader controller to make sure that any call
>> +			 * to Runtime PM acts on both.
> 
> Neither mmsys_dev nor mutex_dev has do pm runtime function.
> Remove these device link or implement these pm runtime.

There's no device-specific one, that's true - however, the generic one still stands
as this is used to keep the power domains on :-)

Cheers,
Angelo

> 
> Regards,
> CK
> 
>> +			 */
>> +			if (controller_priv->mmsys_dev != mtk_crtc->mmsys_dev)
>> +				device_link_add(controller_priv->mmsys_dev,
>> +						mtk_crtc->mmsys_dev,
>> +						DL_FLAG_PM_RUNTIME);
>> +
>> +			if (controller_priv->mutex_dev != priv->mutex_dev)
>> +				device_link_add(controller_priv->mutex_dev,
>> +						priv->mutex_dev,
>> +						DL_FLAG_PM_RUNTIME);
>> +			break;
>> +		}
>> +	}
>> +
>> +	return 0;
>> +}
>> +
> 

