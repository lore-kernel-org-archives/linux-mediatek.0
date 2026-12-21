Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E156B606A31A
	for <linux-mediatek@archiver.kernel.org>; Mon, 21 Dec 2026 20:22:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WT1+DBvL;
	dkim=pass (2048-bit key, unprotected) header.d=squebb.ca header.i=@squebb.ca header.a=rsa-sha256 header.s=fm2 header.b=lVc54NAb;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=jKtBSYLW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Subject:References:In-Reply-To:Message-Id:Cc:To:From:Date:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=e6UPBfCJijuccNJQE+pAkeb8ltO6wPr/uezGbq2Hd8I=; b=WT1+DBvL8Az/qS
	XpUpw5BGgu5vNkgo/faaSNaFixsCeVfAY2vKtKI+PIghtnqRxElBRem1EgwNa5Z2MzMbI0cFx36eO
	TWMFo5SJCNfpe285rijVuUsgnBGAEJhTM02GyAj3fYJ/BZ+C9I9GdhNfqioU/XKrQqM3X7WIe5Xvt
	WgActZRu51BKZlLlPQBGSpxtEKlmR9ZaIl/cMwYnjIFJFBFECdt29oY9yz2pfGNXF/sLNJ+L8G9Th
	yiU71ibj/yYqDVT6AHbdBZZujg78RYnjJJpe+eqVRW+Uky2p4EGCbS9WPGSOYZYRGuNBm9kpRa2HY
	FHAiww95LBohSKvqfW0w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfjuL-00000009BP6-2YUS;
	Mon, 21 Dec 2026 20:22:57 +0000
Received: from fhigh-b8-smtp.messagingengine.com ([202.12.124.159])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfjuH-00000009BNv-2Tnt
	for linux-mediatek@lists.infradead.org;
	Mon, 21 Dec 2026 20:22:56 +0000
Received: from stl-compute-04.internal (stl-compute-04.internal [10.204.2.64])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 118067A0198
	for <linux-mediatek@lists.infradead.org>; Mon, 21 Dec 2026 15:22:53 -0500 (EST)
Received: from stl-imap-02 ([10.204.2.93])
  by stl-compute-04.internal (MEProxy); Mon, 21 Dec 2026 15:22:53 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=squebb.ca; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm2; t=1797884573;
	 x=1797970973; bh=e6UPBfCJijuccNJQE+pAkeb8ltO6wPr/uezGbq2Hd8I=; b=
	lVc54NAbN1+i8Pj+XATrAyxq6oZb3WHnGz3QuZFuVdTTPTrrBV9B892DIBk8buPK
	oa1UaSAcCJGr5XV+NMIDixp1PhG2c+RAJjBKTZQ3V0vwe6llQznsyK28ogurIw/B
	bha1qWg7bRd55m+vaC2KTtWcSLU30wrwBq+sBWnY3garxfzpAyMwl6EWHuT7zkVK
	b7Q1gBRZH8/IgQGEkcP7SZesgzEeJrEmGsWcSn0/cJZbP7/EfxNbAjDeLit5S7q3
	GelkbUqpomymErUsHL2+j1sXQ0mgckynTlILGIuiwGJwxrn1g7bY8M+ojyVDsxkD
	I/EtYbhMCJlqxfhoXc8ViQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797884573; x=
	1797970973; bh=e6UPBfCJijuccNJQE+pAkeb8ltO6wPr/uezGbq2Hd8I=; b=j
	KtBSYLWPGbxfOnfg+u4FN3rOkhQs4QWZGiWvcYXLrd6P7SDhjoNCnHatBJRxjIEh
	NtwXC4bLbkMu1yT4/Sg+AVfccGZVZkv7ZMGjB3hA3S+Awp8WNjVqBEqXfj0fSOlX
	ZhWqjW9y5Eo9am/hL1i86YZK0b8pJ1ynbPSbEM9zz1NVaAn+1+qa83oRMpBF4l96
	rDzVLxAVdhThjOwtJPyK6WHuNEt0Cyu30bLYds1wl53Gm53WKyLJ2I17n/biq+s9
	EiLvlHAYRy9Vb5tk1klL6NlZGD98GXmKbxjAvtn8pP9+OzufBBFaNl7HjcnGn7M4
	oSGsNW+bJaS039rYhBjig==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=squebb.ca a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797884573; d=squebb.ca;
	mf=PG1wZWFyc29uQHNxdWViYi5jYT4=;
	rt=PGxpbnV4LW1lZGlhdGVrQGxpc3RzLmluZnJhZGVhZC5vcmc+;
	s=fm2:rsa-sha256:EBw47WrL+3X9RGpqvR34CI4/kqKy70oxRFh/QazbTa/6G+J
	YQ4fLt3Bw1pgqnm+XxX33eWGBcDV/wPTOHdULfbEqk8j4o56uXSpHZCnhSH5IsNH
	J4OiUea03VmHYbR3qAPU9rs6ckyIcoa2urTCpD+VF9spYJxjL/bSsWENipKQ9VfL
	yxinK0NuB2S/vSs/vbfemykEciuvvEOPEWfwjbNfkAKNFTjnFFAOozktTlBeLvmb
	kcGJL53VR/isZsX7FozcczeOfROKdRmS8mJK7eRaZ35ElZtm1h8eHN9U78bWKxXi
	qSEzx0YvQYqy4Z++JY5agCzd5fyIKpuEFn5ipMw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:Z3uhxxfxV7anxX/ZjzGtoY7uiQSXLRTAFYz4CSvszjM=:KtqTpuKn+lVyAvQZjHt/J+mb4VyGGP3O8+ix3FvOFB4=;
X-ME-Sender: <xms:nIopa3NbVUrdMwy2GFrvOCbqxYIjct7Le9GM1OExSlKUDvU25IXNwg>
    <xme:nIopa8wVFDpaIn-Swe4zyFskhaQ1R2sV-eDZNBwZ6mJjrns06B2Exr-_uZv_y4W7G
    DZ3Gvl-eEmO-DHUBUqBZs8aBDZ67fpILkNW6VPhqYi1KG2-oxatauZy>
X-ME-Proxy-Cause: dmFkZTERhzF+C1IjiSI+YIdgO/RmDehJFf81aaCUydbC+uWZ2MkB71/YQEeSwwWMgGg2V6
    lTiD5jB8siM+24geGj67Iib0IeSkNiC7FXkrW18JWLhqk1A1ZEqfbIhZreof4XCh1fVKjc
    GAE5gw2rbmdzd/rR5e7DGKD6I6f3CDcpb4xkk+hJWQh5W024vmPx0Rb19/3/eY9u4RRzTr
    XHQEGwnkFBIA8seyQxsKFN0J8n2fvQjMsZG/x95+B8uqUTT+B4kYKbhTM82gDl+R80awda
    JETSeiY+57DWgLcU2d94jdAEz5cN0K+sIi5b9VlQwJUUS7AyjeNj+e6JXXnrRsXzCRTaq3
    PDQqvmi7phxciT6h1N93xkDduVL/7mfcmQ/S4P/jJAFcUKfBi+7ceK3DViHaCEo+aANlAr
    b/pkzbKz7t9vwka6dFiY+3r9OXAOI5pJdvPeJeI++kcMVl9tlkQlwA5ZCJrGa9lHPS44jB
    510DqCio1rTfESCPsg8kFwHD1QWUPZt/xQmPah14mJcjkpM2BQ6zBOaVQTqXHIjKKR9Gmn
    d+Elg9YEmJUPoCy0b3d/oKBzVWL1a3a3/KzZAiL1uPGJaYEpTaoNtslqVZz/W7C0GgkslD
    4TKgq032jFEMfst5cSZYgePsjI/hBYnHV8Op1F9N1GvtPod09PLg6DSHYlMQ
X-ME-Proxy: <xmx:nIopa4baa3LNBmnkmHFGJ3s8bMkFy84Gu0QjuJNIG09lHxvd5hWKfg>
    <xmx:nYopa5bmyh62lVOwvY5HRjexQ4OVSDgrEQdpzgrlsTCit1G5VSJk1g>
    <xmx:nYopa9xal6GDKR9LEWv-5GbLL69eK_UO8Ct2Cwc5LO5P9IFB6ueKeg>
    <xmx:nYopa1doVRbMTLj2c21lvGDUIr81ekR1IZCGG5GyQwQNXelkCgsvLg>
    <xmx:nYopa-yixDHmDd1EYcn6zLux7Sa47AGbJAfEEn-945Onsb_QXO0uvTbq>
Feedback-ID: ic2b14614:Fastmail
Received: by mailuser.stl.internal (Postfix, from userid 501)
	id C06622C00085; Mon, 21 Dec 2026 15:22:52 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-ThreadId: AV4Veds6_tu3
Date: Mon, 21 Dec 2026 15:22:32 -0500
From: "Mark Pearson" <mpearson@squebb.ca>
To: "JB Tsai" <jb.tsai@mediatek.com>, nbd@nbd.name, lorenzo@kernel.org
Cc: linux-wireless@vger.kernel.org, linux-mediatek@lists.infradead.org,
 Sean.Wang@mediatek.com, Quan.Zhou@mediatek.com, Ryder.Lee@mediatek.com,
 Shengwei.Lu@mediatek.com, litien.chang@mediatek.com
Message-Id: <4f94107b-c24f-416c-9e73-353686d8ca3f@app.fastmail.com>
In-Reply-To: <20260804062403.642593-1-jb.tsai@mediatek.com>
References: <20260804062403.642593-1-jb.tsai@mediatek.com>
Subject: Re: [PATCH 1/2] [PATCH 1/2] wifi: mt76: mt7925: add IE-parsing helpers for AP
 NSTS extraction for MT7928
Content-Type: text/plain
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_122253_724073_9F265EF2 
X-CRM114-Status: GOOD (  26.17  )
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

On Tue, Aug 4, 2026, at 2:24 AM, JB Tsai wrote:
> From: Shengwei Lu <shengwei.lu@mediatek.com>
>
> Add a dedicated module (ies.c / ies.h) that provides four helpers to
> parse BSS IEs and extract the AP's maximum TX spatial-stream count
> (NSTS):
>
>  - mt7928_ht_nsts_from_ies()  - reads HT Capability TX MCS streams
>  - mt7928_vht_nsts_from_ies() - reads VHT Capability TX MCS map
>  - mt7928_he_nsts_from_ies()  - reads HE Capability TX MCS/NSS for 80 MHz
>  - mt7928_eht_nsts_from_ies() - reads EHT Capability TX MCS/NSS
>
> Also add mt7928_get_bss_suswm_cap() which walks the HT/VHT/HE/EHT caps
> of both the AP (peer link_sta) and the local device (own sband) and
> fills a struct mt7928_suswm_cap {bfer_en, bfee_en, nsts} summarising
> the SU beamforming capabilities and the AP's NSTS count. The
> MT_SU_SWM_{BFER,BFEE,NSTS_MEET} bitmap defines used by the STA_REC_SUSWM
> TLV are also introduced here.
>
> These helpers will be consumed by the STA_REC_SUSWM TLV builder to
> determine whether the AP's NSTS count falls within the device's
> supported spatial-stream limit.
>
> Signed-off-by: Shengwei Lu <shengwei.lu@mediatek.com>
> Co-developed-by: Sean Wang <sean.wang@mediatek.com>
> Signed-off-by: Sean Wang <sean.wang@mediatek.com>
> ---
>  .../wireless/mediatek/mt76/mt7925/Makefile    |   2 +-
>  .../net/wireless/mediatek/mt76/mt7925/ies.c   | 183 ++++++++++++++++++
>  .../net/wireless/mediatek/mt76/mt7925/ies.h   |  31 +++
>  3 files changed, 215 insertions(+), 1 deletion(-)
>  create mode 100644 drivers/net/wireless/mediatek/mt76/mt7925/ies.c
>  create mode 100644 drivers/net/wireless/mediatek/mt76/mt7925/ies.h
>
> diff --git a/drivers/net/wireless/mediatek/mt76/mt7925/Makefile 
> b/drivers/net/wireless/mediatek/mt76/mt7925/Makefile
> index f9dcc0bba393..af62c775c3d6 100644
> --- a/drivers/net/wireless/mediatek/mt76/mt7925/Makefile
> +++ b/drivers/net/wireless/mediatek/mt76/mt7925/Makefile
> @@ -4,7 +4,7 @@ obj-$(CONFIG_MT7925_COMMON) += mt7925-common.o
>  obj-$(CONFIG_MT7925E) += mt7925e.o
>  obj-$(CONFIG_MT7925U) += mt7925u.o
> 
> -mt7925-common-y := mac.o mcu.o regd.o main.o init.o debugfs.o nan.o
> +mt7925-common-y := mac.o mcu.o regd.o main.o init.o debugfs.o nan.o 
> ies.o
>  mt7925-common-$(CONFIG_NL80211_TESTMODE) += testmode.o
>  mt7925e-y := pci.o pci_mac.o pci_mcu.o
>  mt7925u-y := usb.o
> diff --git a/drivers/net/wireless/mediatek/mt76/mt7925/ies.c 
> b/drivers/net/wireless/mediatek/mt76/mt7925/ies.c
> new file mode 100644
> index 000000000000..0eb7dc7665b3
> --- /dev/null
> +++ b/drivers/net/wireless/mediatek/mt76/mt7925/ies.c
> @@ -0,0 +1,183 @@
> +// SPDX-License-Identifier: BSD-3-Clause-Clear
> +/* Copyright (C) 2026 MediaTek Inc. */
> +
> +#include <linux/ieee80211.h>
> +#include <net/cfg80211.h>
> +#include <net/mac80211.h>
> +#include "ies.h"
> +
> +u8 mt7928_ht_nsts_from_ies(const struct cfg80211_bss_ies *ies)
> +{
> +	const struct ieee80211_ht_cap *ht_cap;
> +	const struct element *elem;
> +	u8 nsts = 0, i, max_tx_streams;
> +
> +	elem = cfg80211_find_elem(WLAN_EID_HT_CAPABILITY,
> +				  ies->data, ies->len);
> +	if (!elem || elem->datalen < sizeof(*ht_cap))
> +		return 0;
> +
> +	ht_cap = (const void *)elem->data;
> +
> +	if ((ht_cap->mcs.tx_params & IEEE80211_HT_MCS_TX_RX_DIFF) &&
> +	    (ht_cap->mcs.tx_params & IEEE80211_HT_MCS_TX_DEFINED))
> +		max_tx_streams =
> +			((ht_cap->mcs.tx_params & IEEE80211_HT_MCS_TX_MAX_STREAMS_MASK)
> +				>> IEEE80211_HT_MCS_TX_MAX_STREAMS_SHIFT) + 1;
> +	else
> +		max_tx_streams = IEEE80211_HT_MCS_TX_MAX_STREAMS;
> +
> +	for (i = 0; i < max_tx_streams; i++) {
> +		if (ht_cap->mcs.rx_mask[i])
> +			nsts = i + 1;
> +	}
> +
> +	return nsts;
> +}
> +
> +u8 mt7928_vht_nsts_from_ies(const struct cfg80211_bss_ies *ies)
> +{
> +	const struct ieee80211_vht_cap *vht_cap;
> +	const struct element *elem;
> +	u16 tx_mcs_map;
> +	u8 nsts = 0, i;
> +
> +	elem = cfg80211_find_elem(WLAN_EID_VHT_CAPABILITY,
> +				  ies->data, ies->len);
> +	if (!elem || elem->datalen < sizeof(*vht_cap))
> +		return 0;
> +
> +	vht_cap = (const void *)elem->data;
> +	tx_mcs_map = le16_to_cpu(vht_cap->supp_mcs.tx_mcs_map);
> +
> +	for (i = 0; i < 8; i++) {
> +		if (((tx_mcs_map >> (2 * i)) & 0x3) != 
> IEEE80211_VHT_MCS_NOT_SUPPORTED)
> +			nsts = i + 1;
> +	}
> +
> +	return nsts;
> +}
> +
> +u8 mt7928_he_nsts_from_ies(const struct cfg80211_bss_ies *ies)
> +{
> +	const struct ieee80211_he_cap_elem *he_cap;
> +	const struct ieee80211_he_mcs_nss_supp *mcs_nss;
> +	const struct element *elem;
> +	u8 mcs_nss_size;
> +	u16 tx_mcs_80;
> +	u8 nsts = 0, i;
> +
> +	elem = cfg80211_find_ext_elem(WLAN_EID_EXT_HE_CAPABILITY,
> +				      ies->data, ies->len);
> +
> +	if (!elem || elem->datalen < 1 + sizeof(*he_cap))
> +		return 0;
> +
> +	he_cap = (const void *)(elem->data + 1);
> +	mcs_nss_size = ieee80211_he_mcs_nss_size(he_cap);
> +
> +	if (elem->datalen < 1 + sizeof(*he_cap) + mcs_nss_size)
> +		return 0;
> +
> +	mcs_nss = (const void *)(he_cap + 1);
> +	tx_mcs_80 = le16_to_cpu(mcs_nss->tx_mcs_80);
> +
> +	for (i = 0; i < 8; i++) {
> +		if (((tx_mcs_80 >> (2 * i)) & 0x3) != IEEE80211_HE_MCS_NOT_SUPPORTED)
> +			nsts = i + 1;
> +	}
> +
> +	return nsts;
> +}
> +
> +u8 mt7928_eht_nsts_from_ies(const struct cfg80211_bss_ies *ies)
> +{
> +	const struct ieee80211_eht_cap_elem_fixed *eht_cap;
> +	const struct ieee80211_he_cap_elem *he_cap;
> +	const struct element *eht_elem, *he_elem;
> +	const u8 *mcs_nss_data;
> +	u8 mcs_nss_size;
> +	u8 nsts = 0, i;
> +
> +	eht_elem = cfg80211_find_ext_elem(WLAN_EID_EXT_EHT_CAPABILITY,
> +					  ies->data, ies->len);
> +	if (!eht_elem || eht_elem->datalen < 1 + sizeof(*eht_cap))
> +		return 0;
> +
> +	he_elem = cfg80211_find_ext_elem(WLAN_EID_EXT_HE_CAPABILITY,
> +					 ies->data, ies->len);
> +	if (!he_elem || he_elem->datalen < 1 + sizeof(*he_cap))
> +		return 0;
> +
> +	eht_cap = (const void *)(eht_elem->data + 1);
> +	he_cap = (const void *)(he_elem->data + 1);
> +
> +	mcs_nss_size = ieee80211_eht_mcs_nss_size(he_cap, eht_cap, true);
> +	if (eht_elem->datalen < 1 + sizeof(*eht_cap) + mcs_nss_size)
> +		return 0;
> +
> +	mcs_nss_data = (const u8 *)(eht_cap + 1);
> +
> +	for (i = 0; i < mcs_nss_size; i++)
> +		nsts = (mcs_nss_data[i] >> 4) & 0xf;
> +
> +	return nsts;
> +}
> +
> +void mt7928_get_bss_suswm_cap(const struct cfg80211_bss_ies *ies,
> +			      const struct ieee80211_link_sta *link_sta,
> +			      const struct ieee80211_supported_band *own_sband,
> +			      enum nl80211_iftype iftype,
> +			      struct mt7928_suswm_cap *cap)
> +{
> +	const struct ieee80211_sta_ht_cap *ht_cap = &link_sta->ht_cap;
> +	const struct ieee80211_sta_vht_cap *vht_cap = &link_sta->vht_cap;
> +	const struct ieee80211_sta_he_cap *he_cap = &link_sta->he_cap;
> +	const struct ieee80211_sta_eht_cap *eht_cap = &link_sta->eht_cap;
> +	const struct ieee80211_sta_vht_cap *own_vht_cap = &own_sband->vht_cap;
> +	const struct ieee80211_sta_he_cap *own_he_cap =
> +		ieee80211_get_he_iftype_cap(own_sband, iftype);
> +	const struct ieee80211_sta_eht_cap *own_eht_cap =
> +		ieee80211_get_eht_iftype_cap(own_sband, iftype);
> +
> +	cap->bfer_en = false;
> +	cap->bfee_en = false;
> +	cap->nsts = 0;
> +
> +	if (ht_cap->ht_supported)
> +		cap->nsts = mt7928_ht_nsts_from_ies(ies);
> +
> +	if (vht_cap->vht_supported) {
> +		if (vht_cap->cap & IEEE80211_VHT_CAP_SU_BEAMFORMER_CAPABLE)
> +			cap->bfer_en = true;
> +
> +		if (own_vht_cap->cap & IEEE80211_VHT_CAP_SU_BEAMFORMEE_CAPABLE)
> +			cap->bfee_en = true;
> +
> +		cap->nsts = mt7928_vht_nsts_from_ies(ies);
> +	}
> +
> +	if (he_cap->has_he && own_he_cap) {
> +		if (he_cap->he_cap_elem.phy_cap_info[3] &
> +		    IEEE80211_HE_PHY_CAP3_SU_BEAMFORMER)
> +			cap->bfer_en = true;
> +
> +		if (own_he_cap->he_cap_elem.phy_cap_info[4] &
> +		    IEEE80211_HE_PHY_CAP4_SU_BEAMFORMEE)
> +			cap->bfee_en = true;
> +
> +		cap->nsts = mt7928_he_nsts_from_ies(ies);
> +	}
> +
> +	if (eht_cap->has_eht && own_eht_cap) {
> +		if (eht_cap->eht_cap_elem.phy_cap_info[0] &
> +		    IEEE80211_EHT_PHY_CAP0_SU_BEAMFORMER)
> +			cap->bfer_en = true;
> +
> +		if (own_eht_cap->eht_cap_elem.phy_cap_info[0] &
> +		    IEEE80211_EHT_PHY_CAP0_SU_BEAMFORMEE)
> +			cap->bfee_en = true;
> +
> +		cap->nsts = mt7928_eht_nsts_from_ies(ies);
> +	}
> +}
> diff --git a/drivers/net/wireless/mediatek/mt76/mt7925/ies.h 
> b/drivers/net/wireless/mediatek/mt76/mt7925/ies.h
> new file mode 100644
> index 000000000000..a1239f22ef54
> --- /dev/null
> +++ b/drivers/net/wireless/mediatek/mt76/mt7925/ies.h
> @@ -0,0 +1,31 @@
> +/* SPDX-License-Identifier: BSD-3-Clause-Clear */
> +/* Copyright (C) 2026 MediaTek Inc. */
> +
> +#ifndef __MT7925_IES_H
> +#define __MT7925_IES_H
> +
> +#include <net/cfg80211.h>
> +#include <net/mac80211.h>
> +
> +#define MT_SU_SWM_BFER		BIT(0)
> +#define MT_SU_SWM_BFEE		BIT(1)
> +#define MT_SU_SWM_NSTS_MEET	BIT(2)
> +
> +struct mt7928_suswm_cap {
> +	bool bfee_en;
> +	bool bfer_en;
> +	u8 nsts;
> +};
> +
> +u8 mt7928_ht_nsts_from_ies(const struct cfg80211_bss_ies *ies);
> +u8 mt7928_vht_nsts_from_ies(const struct cfg80211_bss_ies *ies);
> +u8 mt7928_he_nsts_from_ies(const struct cfg80211_bss_ies *ies);
> +u8 mt7928_eht_nsts_from_ies(const struct cfg80211_bss_ies *ies);
> +
> +void mt7928_get_bss_suswm_cap(const struct cfg80211_bss_ies *ies,
> +			      const struct ieee80211_link_sta *link_sta,
> +			      const struct ieee80211_supported_band *own_sband,
> +			      enum nl80211_iftype iftype,
> +			      struct mt7928_suswm_cap *cap);
> +
> +#endif /* __MT7925_IES_H */

Confirmed that this is needed to allow the MT9728 Wifi device on my Lenovo Thinkpad T14 AMD G8 to work correctly.

Tested-by: Mark Pearson <mpearson-lenovo@squebb.ca>

Mark

