Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6A38606A31A
	for <linux-mediatek@archiver.kernel.org>; Mon, 21 Dec 2026 20:22:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=oBVKzwCy;
	dkim=pass (2048-bit key, unprotected) header.d=squebb.ca header.i=@squebb.ca header.a=rsa-sha256 header.s=fm2 header.b=ZaN3WyzD;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Lkch943L
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Subject:References:In-Reply-To:Message-Id:Cc:To:From:Date:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=w8y+vfyJk7+vKUi37TK/kjE5lNmy0WCSIFHvAGr85IM=; b=oBVKzwCy0/Cwf6
	0rCQsTQHOm5w9ofrUnsB/lr2WAlCS+Rx0Wdax3hgiothtAfxzpPtIpy4ZsjOx0ExGndZ3MGGvVEk5
	OTMYSvguIV0TqAFZtoiFt4v7yEwzT4nppmpvw7I5bRD1UAUkd0jus0KtjhBabwrejfKs3vZHvqDhG
	a9Xjn6QgQHQ/3+ThYqdyjsQpKdgXBTej5jAlKbfr2cPzfdnXvQdHLO2Fgy6GhX9nxDHILwVodBLsd
	4gxIO4wDtrZiqPnkELhX7O2OkMJe+Bdp0ZhuBPG+4HvYoOUpTEejqk94wEAN2O3l9J43I541LOSPU
	5nJLlTAtd8oM1nYmThrg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfjtx-00000009BHX-1fda;
	Mon, 21 Dec 2026 20:22:33 +0000
Received: from fhigh-b8-smtp.messagingengine.com ([202.12.124.159])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfjtu-00000009BGm-0aPI
	for linux-mediatek@lists.infradead.org;
	Mon, 21 Dec 2026 20:22:31 +0000
Received: from stl-compute-04.internal (stl-compute-04.internal [10.204.2.64])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 994887A01A0
	for <linux-mediatek@lists.infradead.org>; Mon, 21 Dec 2026 15:22:29 -0500 (EST)
Received: from stl-imap-02 ([10.204.2.93])
  by stl-compute-04.internal (MEProxy); Mon, 21 Dec 2026 15:22:29 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=squebb.ca; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm2; t=1797884549;
	 x=1797970949; bh=w8y+vfyJk7+vKUi37TK/kjE5lNmy0WCSIFHvAGr85IM=; b=
	ZaN3WyzDEJ65CwzzMp6GhelPQXCMzLBAH1nP0VK5IEsUZOY730giyNkA4IhSgf1K
	JnIjQXxPIDL2pucyHeC0FzYCy91dMowyz04GwBOA5rS01xoY5giSsEv1uG2jw1Xy
	2NZMkyUMYxPEVaog2M1y3LFki90H4Fo/Nx/Zqe1VUiBJy3bek2s43HjqPKj63Qnh
	Orik9pNzmXPEqL1QxVXdlp0HrpQ2IyboapvNK4P9GMrTTXlF3cVxFdSenYYV364/
	eW0W8ilzsm/DvFL21NUAmLhxpFndPG9p9mE/aSl+4BQ7VYyypPiRWdiNUgBTbvB2
	5WKG5pbCLx/iqtc5c3mSIA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797884549; x=
	1797970949; bh=w8y+vfyJk7+vKUi37TK/kjE5lNmy0WCSIFHvAGr85IM=; b=L
	kch943L+ehVcPMxeBfEj6OuZMqKmMEJy74B8XsyefNWbNPmR9KWzdbBP321B+LD7
	Wm0nrVgHprQAZWEXbGsSbwa5dX4kNPrbTqLUjyMHLIsz3OhgwJPkYLQNSLjqQxhY
	YNldknmQytdC/+Y4yKOhxURGEwiaBGu1Xq2GBWL2YCYIRMQw84J8I+WK52vLMn+O
	Uv5CWaJpYrGeRM/UZXC9zfRfOTyN8NWL5/ym0bFKgNlijmil9RGt0eiWGuPXJJW8
	ui5Yxj9BOAcl11DsSEw5cUQYtiyAKIJfLE5Szlev+vlVcqENpnIICEOU9loWiWxa
	qXZwy2BCevmEAXoGKeCbQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=squebb.ca a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797884549; d=squebb.ca;
	mf=PG1wZWFyc29uQHNxdWViYi5jYT4=;
	rt=PGxpbnV4LW1lZGlhdGVrQGxpc3RzLmluZnJhZGVhZC5vcmc+;
	s=fm2:rsa-sha256:d2K+LmPQMYu+eeMXQ6xB2r23d4n1mlFAWvnrUE+uc+slcxT
	qj/y7tq+HWALUa3WaDpmPNmPKlGsowQ9Ur4CqPwcdKYhHUs1OEdZIueRkXDAUM/o
	GOcISI5kk+qaCVDRNWk34B5V3ZkWcXbWbR+dq/IoXy0qSOhTcqNKSLA76yE26BZx
	nrefkvVPE/7DNAm5Ldx/ftFPVLEfxJQ/y8CdmfajPjxa2Xis9tjzGE/SwTDxH6j3
	wlyFmx9P9qW26zNkvdwSFQW9nJq2qYawgDj0mYUHPX/+UhCbzjmyHwX8xbM+eIcZ
	XqezfP8PuXR2q9hbL92kZ38V9OTBEcVZdwz9FZQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:edIoYkXqs/zVhpI8flqWdkBXtNVnP9MD88cnvfy2WCA=:LVKZZNwyiXZzYnaToSQEKbjjJ4wPx8bxkTtP/4VYPjQ=;
X-ME-Sender: <xms:hYopa6p2_HNMTg9fMN2OoOOPXrK0LCMgDYcAT6Gj7-xtAxvxVhRaUw>
    <xme:hYopazcWYuFlAbi7XkbR9zvy7_RHdX8jPuyWXairqROy_0Re2sceyIyUZKgMi7csI
    IT6bTptRlPpmvdICJRfyRkzo9ih55B0_zEAsSioo0FgrVI5DEP34Aht>
X-ME-Proxy-Cause: dmFkZTFJwDB7V4BlvOG49J109qMJ5Wfthu4ipWVBQL7QxQpEVz7FlRvmgNIkXQ8VkZdQhI
    LsIsxoiZd5KYBZvNZgQjsKj2pMKkCIWQVXSeIZaThdP0z4oQaRSnYNG9xHKIog+VRC/NIF
    TzM10OfsK0y16nZVxofO5HfSJWjMX5DRlusEbwKGI90Umk361MWm+pQHSX2mcAS/sxYoeg
    8S5aSaE3ukszMNT/30SdP6EksB0K5bPiVWIbDyMcUOd0KW2+VISZ29lxd5YN44gkPDRk7o
    +vAGXlkxqJrBWwEEpZQxCRbSuD1A+YErXQk0krhbZyfOrR+XQYlLRmraQmhtGBB0y6UzbD
    UXm1ylMlGTsXPyg4HdG0ojOwTzxOEKocwJHWAOQy59VKZDciGoWeIDUEdCUm0nYL8O3ZtV
    xvQ38e6PcYfjFLNYDo7kGZ8k89MaGFK0xptx6mQIB3QhhBecDAB8qXL8qvMdojnzO36QkW
    LjLbVQTPa8wXjJYBGjuajdWpSmMd+FZQ+SJehstu51+/+Xl5CDp8Hm2IwoPg27wi1K0mig
    x/WGinZ9uaGDqSg0I9+eV0Djv56rGjtG7yz5oe3xx5mDnUdYN9pSx2RTFp+B6/+7bfjEsy
    /IxzNAxeifMzdvQo0OW7bpYeMLlZgMVdIqrvxipHgj2eK1wJ9dA7e921o1OQ
X-ME-Proxy: <xmx:hYopaxXRqTZfMpt4yxsuCSORFjuPaBOSy6ZFFfPp0cwjS2fuCtKBdg>
    <xmx:hYopa3lbhaZBVvKEmmFAMo_aTI2m0ujZNAzDx8wZCAYcsFffY3k8hg>
    <xmx:hYopa4MRQ4zjMXVM6mSHywslNBFTXCE-1sTKWcMQIKaGLLPmqWs-Sw>
    <xmx:hYopa3I3gHv_dMW_6KYowLOZ77bo4vkgSIra9MWE_oQOnpakv7P3kA>
    <xmx:hYopa79YESSPkeIt2zuQmJrc2vXmpVegEFgcmfA00Mjc4w01lm9FTx-g>
Feedback-ID: ic2b14614:Fastmail
Received: by mailuser.stl.internal (Postfix, from userid 501)
	id 539422C00085; Mon, 21 Dec 2026 15:22:29 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-ThreadId: AzuHg64vwG-k
Date: Mon, 21 Dec 2026 15:22:09 -0500
From: "Mark Pearson" <mpearson@squebb.ca>
To: "JB Tsai" <jb.tsai@mediatek.com>, nbd@nbd.name, lorenzo@kernel.org
Cc: linux-wireless@vger.kernel.org, linux-mediatek@lists.infradead.org,
 Sean.Wang@mediatek.com, Quan.Zhou@mediatek.com, Ryder.Lee@mediatek.com,
 litien.chang@mediatek.com, Charlie-cy.Wu@mediatek.com
Message-Id: <5ea49ed5-0fc4-4ff7-9598-a09eb9642818@app.fastmail.com>
In-Reply-To: <20260804062507.643024-1-jb.tsai@mediatek.com>
References: <20260804062507.643024-1-jb.tsai@mediatek.com>
Subject: Re: [PATCH v2] wifi: mt76: connac3: implement 6GHz power type detection and
 dynamic CLC filtering
Content-Type: text/plain
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_122230_271239_B8F344B9 
X-CRM114-Status: GOOD (  26.54  )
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



On Tue, Aug 4, 2026, at 2:25 AM, JB Tsai wrote:
> From: Charlie-cy Wu <Charlie-cy.Wu@mediatek.com>
>
> This patch enhances 6GHz regulatory handling by implementing proper
> power type detection and selective CLC (Country Location Configuration)
> table filtering.
>
> Changes in main.c:
> 1. Add mt7925_regd_set_6ghz_power_type() with multi-source channel
>    detection fallback mechanism:
>    - Primary: link_conf->chanreq.oper.chan (per-link BSS config)
>    - Secondary: vif->bss_conf.chanreq.oper.chan (default link)
>    - Tertiary: phy->mt76->chandef.chan (PHY layer)
> 2. Move mt7925_calc_vif_num() and mt7925_regd_set_6ghz_power_type()
>    before mt7925_mac_link_sta_add() to avoid implicit declaration
> 3. Call mt7925_regd_set_6ghz_power_type() in station add/remove paths
>
> Changes in mcu.c:
> 1. Add power_type_change parameter to __mt7925_mcu_set_clc() and
>    related functions to distinguish between regulatory updates and
>    power type changes
> 2. Implement CLC table filtering logic:
>    - When power_type_change=false (from mt7925_mcu_regd_update):
>      Send 2/5G ('-'), 6G LPI ('0'), and 6G VLP ('2') tables
>    - When power_type_change=true (from mt7925_regd_set_6ghz_power_type):
>      Send only the specific 6G power table matching current power_type
> 3. Map power_type to CLC type codes:
>    MT_AP_LPI -> '0', MT_AP_SP -> '1', MT_AP_VLP -> '2'
> 4. Add env_6g field to CLC request structure to pass power type to FW
>
> This fixes the issue where vif->bss_conf.chanreq.oper.chan was NULL
> during early connection stages, and enables proper 6GHz power type
> switching based on regulatory requirements.
>
> Signed-off-by: Charlie-cy Wu <Charlie-cy.Wu@mediatek.com>
> ---
> v2: rebase to fix build error
>
> ---
>  .../net/wireless/mediatek/mt76/mt7925/main.c  | 86 ++++++++++++++++++-
>  .../net/wireless/mediatek/mt76/mt7925/mcu.c   | 46 ++++++++--
>  .../wireless/mediatek/mt76/mt7925/mt7925.h    |  4 +-
>  .../net/wireless/mediatek/mt76/mt7925/regd.c  | 10 +--
>  4 files changed, 134 insertions(+), 12 deletions(-)
>
> diff --git a/drivers/net/wireless/mediatek/mt76/mt7925/main.c 
> b/drivers/net/wireless/mediatek/mt76/mt7925/main.c
> index 8813fd00d569..5d38c7e7f5f7 100644
> --- a/drivers/net/wireless/mediatek/mt76/mt7925/main.c
> +++ b/drivers/net/wireless/mediatek/mt76/mt7925/main.c
> @@ -884,6 +884,86 @@ mt7925_get_rates_table(struct ieee80211_hw *hw, 
> struct ieee80211_vif *vif,
>  	return mvif->basic_rates_idx;
>  }
> 
> +static void
> +mt7925_calc_vif_num(void *priv, u8 *mac, struct ieee80211_vif *vif)
> +{
> +	u32 *num = priv;
> +
> +	if (!priv)
> +		return;
> +
> +	switch (vif->type) {
> +	case NL80211_IFTYPE_STATION:
> +	case NL80211_IFTYPE_P2P_CLIENT:
> +	case NL80211_IFTYPE_AP:
> +	case NL80211_IFTYPE_P2P_GO:
> +		*num += 1;
> +		break;
> +	default:
> +		break;
> +	}
> +}
> +
> +static void
> +mt7925_regd_set_6ghz_power_type(struct ieee80211_vif *vif,
> +				struct ieee80211_bss_conf *link_conf,
> +				bool is_add)
> +{
> +	struct mt792x_vif *mvif = (struct mt792x_vif *)vif->drv_priv;
> +	struct mt792x_phy *phy = mvif->phy;
> +	struct mt792x_dev *dev = phy->dev;
> +	struct ieee80211_channel *chan = NULL;
> +	u32 valid_vif_num = 0;
> +	enum mt792x_reg_power_type old_power_type;
> +	bool power_type_changed = false;
> +
> +	old_power_type = phy->power_type;
> +
> +	/* Try to get channel from link_conf first, then vif->bss_conf, then phy */
> +	if (link_conf && link_conf->chanreq.oper.chan)
> +		chan = link_conf->chanreq.oper.chan;
> +	else if (vif->bss_conf.chanreq.oper.chan)
> +		chan = vif->bss_conf.chanreq.oper.chan;
> +	else if (phy->mt76->chandef.chan)
> +		chan = phy->mt76->chandef.chan;
> +
> +	ieee80211_iterate_active_interfaces(mt76_hw(dev),
> +					    IEEE80211_IFACE_ITER_RESUME_ALL,
> +					    mt7925_calc_vif_num, &valid_vif_num);
> +
> +	if (valid_vif_num > 1) {
> +		phy->power_type = MT_AP_DEFAULT;
> +		goto out;
> +	}
> +
> +	if (!is_add)
> +		vif->bss_conf.power_type = IEEE80211_REG_UNSET_AP;
> +
> +	switch (vif->bss_conf.power_type) {
> +	case IEEE80211_REG_SP_AP:
> +		phy->power_type = MT_AP_SP;
> +		break;
> +	case IEEE80211_REG_VLP_AP:
> +		phy->power_type = MT_AP_VLP;
> +		break;
> +	case IEEE80211_REG_LPI_AP:
> +		phy->power_type = MT_AP_LPI;
> +		break;
> +	case IEEE80211_REG_UNSET_AP:
> +		phy->power_type = MT_AP_UNSET;
> +		break;
> +	default:
> +		phy->power_type = MT_AP_DEFAULT;
> +		break;
> +	}
> +
> +out:
> +	power_type_changed = (old_power_type != phy->power_type);
> +
> +	if (power_type_changed && chan && chan->band == NL80211_BAND_6GHZ)
> +		mt7925_mcu_apply_regd(dev, dev->mt76.alpha2, dev->country_ie_env, true);
> +}
> +
>  static int mt7925_mac_link_sta_add(struct mt76_dev *mdev,
>  				   struct ieee80211_vif *vif,
>  				   struct ieee80211_link_sta *link_sta,
> @@ -1006,6 +1086,8 @@ static int mt7925_mac_link_sta_add(struct mt76_dev *mdev,
>  			goto out_pm;
>  	}
> 
> +	mt7925_regd_set_6ghz_power_type(vif, link_conf, true);
> +
>  	mt76_connac_power_save_sched(&dev->mphy, &dev->pm);
> 
>  	return 0;
> @@ -1279,6 +1361,8 @@ static void mt7925_mac_link_sta_remove(struct 
> mt76_dev *mdev,
>  	mt76_wcid_cleanup(mdev, wcid);
>  	mt76_wcid_mask_clear(mdev->wcid_mask, idx);
> 
> +	mt7925_regd_set_6ghz_power_type(vif, link_conf, false);
> +
>  	mt76_connac_power_save_sched(&dev->mphy, &dev->pm);
>  }
> 
> @@ -1829,7 +1913,7 @@ static int mt7925_set_sar_specs(struct ieee80211_hw *hw,
> 
>  	mt792x_mutex_acquire(dev);
>  	err = mt7925_mcu_set_clc(dev, dev->mt76.alpha2,
> -			 dev->country_ie_env);
> +				 dev->country_ie_env, false);
>  	if (err < 0)
>  		goto out;
> 
> diff --git a/drivers/net/wireless/mediatek/mt76/mt7925/mcu.c 
> b/drivers/net/wireless/mediatek/mt76/mt7925/mcu.c
> index bebac21e4d38..76f26cb36f24 100644
> --- a/drivers/net/wireless/mediatek/mt76/mt7925/mcu.c
> +++ b/drivers/net/wireless/mediatek/mt76/mt7925/mcu.c
> @@ -3504,7 +3504,7 @@ EXPORT_SYMBOL_GPL(mt7925_mcu_set_channel_domain);
>  static int
>  __mt7925_mcu_set_clc(struct mt792x_dev *dev, u8 *alpha2,
>  		     enum environment_cap env_cap,
> -		     struct mt7925_clc *clc, u8 idx)
> +		     struct mt7925_clc *clc, u8 idx, bool power_type_change)
>  {
>  	struct mt7925_clc_segment *seg;
>  	struct sk_buff *skb;
> @@ -3522,19 +3522,38 @@ __mt7925_mcu_set_clc(struct mt792x_dev *dev, u8 
> *alpha2,
>  		u8 pad1;
>  		u8 alpha2[2];
>  		u8 type[2];
> -		u8 rsvd[64];
> +		u8 env_6g;
> +		u8 rsvd[63];
>  	} __packed req = {
>  		.tag = cpu_to_le16(0x3),
> 
>  		.idx = idx,
>  		.env = env_cap,
> +		.env_6g = dev->phy.power_type,
>  	};
>  	int ret, valid_cnt = 0;
>  	u8 *pos, *last_pos;
> +	u8 target_6g_type;
> 
>  	if (!clc)
>  		return 0;
> 
> +	/* Determine target 6G power type based on phy->power_type */
> +	switch (dev->phy.power_type) {
> +	case MT_AP_LPI:
> +		target_6g_type = '0';
> +		break;
> +	case MT_AP_SP:
> +		target_6g_type = '1';
> +		break;
> +	case MT_AP_VLP:
> +		target_6g_type = '2';
> +		break;
> +	default:
> +		target_6g_type = '0'; /* default to LPI */
> +		break;
> +	}
> +
>  	req.ver = clc->ver;
>  	pos = clc->data + sizeof(*seg) * clc->t0.nr_seg;
>  	last_pos = clc->data + le32_to_cpu(*(__le32 *)(clc->data + 4));
> @@ -3546,6 +3565,23 @@ __mt7925_mcu_set_clc(struct mt792x_dev *dev, u8 *alpha2,
>  		    rule->alpha2[1] != alpha2[1])
>  			continue;
> 
> +		/* Filter power tables based on call source:
> +		 * power_type_change == false: from mt7925_mcu_regd_update()
> +		 *   - Send 2/5G ('-') and 6G LPI ('0') and 6G VLP ('2')
> +		 * power_type_change == true: from mt7925_regd_set_6ghz_power_type()
> +		 *   - Send only the specific 6G power table based on power_type
> +		 */
> +		if (power_type_change) {
> +			/* Only send the specific 6G power table */
> +			if (rule->type[0] != target_6g_type)
> +				continue;
> +		} else {
> +			/* Send 2/5G and 6G LPI and VLP only */
> +			if (rule->type[0] != '-' && rule->type[0] != '0' &&
> +			    rule->type[0] != '2')
> +				continue;
> +		}
> +
>  		seg = (struct mt7925_clc_segment *)clc->data
>  			  + rule->seg_idx - 1;
> 
> @@ -3579,7 +3615,7 @@ __mt7925_mcu_set_clc(struct mt792x_dev *dev, u8 *alpha2,
>  }
> 
>  int mt7925_mcu_set_clc(struct mt792x_dev *dev, u8 *alpha2,
> -		       enum environment_cap env_cap)
> +		       enum environment_cap env_cap, bool power_type_change)
>  {
>  	struct mt792x_phy *phy = (struct mt792x_phy *)&dev->phy;
>  	int i, ret;
> @@ -3594,13 +3630,13 @@ int mt7925_mcu_set_clc(struct mt792x_dev *dev, 
> u8 *alpha2,
>  			continue;
> 
>  		ret = __mt7925_mcu_set_clc(dev, alpha2, env_cap,
> -					   phy->clc[i], i);
> +					   phy->clc[i], i, power_type_change);
> 
>  		/* If no country found, set "00" as default */
>  		if (ret == -ENOENT)
>  			ret = __mt7925_mcu_set_clc(dev, "00",
>  						   ENVIRON_INDOOR,
> -						   phy->clc[i], i);
> +						   phy->clc[i], i, power_type_change);
>  		if (ret < 0)
>  			return ret;
>  	}
> diff --git a/drivers/net/wireless/mediatek/mt76/mt7925/mt7925.h 
> b/drivers/net/wireless/mediatek/mt76/mt7925/mt7925.h
> index 321e732347f2..e3fef41cbb33 100644
> --- a/drivers/net/wireless/mediatek/mt76/mt7925/mt7925.h
> +++ b/drivers/net/wireless/mediatek/mt76/mt7925/mt7925.h
> @@ -385,7 +385,9 @@ int mt7925_set_tx_sar_pwr(struct ieee80211_hw *hw,
> 
>  int mt7925_mcu_regval(struct mt792x_dev *dev, u32 regidx, u32 *val, 
> bool set);
>  int mt7925_mcu_set_clc(struct mt792x_dev *dev, u8 *alpha2,
> -		       enum environment_cap env_cap);
> +		       enum environment_cap env_cap, bool power_type_change);
> +int mt7925_mcu_apply_regd(struct mt792x_dev *dev, u8 *alpha2,
> +			  enum environment_cap env, bool power_type_change);
>  int mt7925_mcu_set_mlo_roc(struct mt792x_phy *phy, struct 
> mt792x_bss_conf *mconf,
>  			   u16 sel_links, int duration, u8 token_id);
>  int mt7925_mcu_set_roc(struct mt792x_phy *phy, struct mt792x_bss_conf 
> *mconf,
> diff --git a/drivers/net/wireless/mediatek/mt76/mt7925/regd.c 
> b/drivers/net/wireless/mediatek/mt76/mt7925/regd.c
> index 3eb3f172dba4..a039ec3ee47b 100644
> --- a/drivers/net/wireless/mediatek/mt76/mt7925/regd.c
> +++ b/drivers/net/wireless/mediatek/mt76/mt7925/regd.c
> @@ -137,14 +137,14 @@ mt7925_regd_channel_update(struct wiphy *wiphy, 
> struct mt792x_dev *dev)
>  	}
>  }
> 
> -static int mt7925_mcu_apply_regd(struct mt792x_dev *dev, u8 *alpha2,
> -				  enum environment_cap env)
> +int mt7925_mcu_apply_regd(struct mt792x_dev *dev, u8 *alpha2,
> +			  enum environment_cap env, bool power_type_change)
>  {
>  	struct ieee80211_hw *hw = mt76_hw(dev);
>  	struct wiphy *wiphy = hw->wiphy;
>  	int ret;
> 
> -	ret = mt7925_mcu_set_clc(dev, alpha2, env);
> +	ret = mt7925_mcu_set_clc(dev, alpha2, env, power_type_change);
>  	if (ret < 0)
>  		return ret;
> 
> @@ -167,7 +167,7 @@ int mt7925_mcu_regd_update(struct mt792x_dev *dev, 
> u8 *alpha2,
> 
>  	mt792x_mutex_acquire(dev);
>  	if (dev->regd_change)
> -		ret = mt7925_mcu_apply_regd(dev, alpha2, country_ie_env);
> +		ret = mt7925_mcu_apply_regd(dev, alpha2, country_ie_env, false);
>  	mt792x_mutex_release(dev);
>  	dev->regd_change = false;
>  	dev->regd_in_progress = false;
> @@ -407,7 +407,7 @@ int mt7925_regd_change(struct mt792x_phy *phy, char *alpha2)
>  	} else if (phy->chip_cap & MT792x_CHIP_CAP_11D_EN) {
>  		return regulatory_hint(wiphy, alpha2);
>  	} else {
> -		return mt7925_mcu_set_clc(dev, alpha2, ENVIRON_INDOOR);
> +		return mt7925_mcu_set_clc(dev, alpha2, ENVIRON_INDOOR, false);
>  	}
>  }
>  EXPORT_SYMBOL_GPL(mt7925_regd_change);

Confirmed that this is needed to allow the MT9728 Wifi device on my Lenovo Thinkpad T14 AMD G8 to work correctly.

Tested-by: Mark Pearson <mpearson-lenovo@squebb.ca>

Mark

